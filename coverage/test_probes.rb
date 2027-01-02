# frozen_string_literal: true

require "open3"
require "prism"
require "minitest/autorun"
require_relative "probes"

class ApiProbesTest < Minitest::Test
  def test_method_and_load_probes_stay_separate
    methods, loads = ApiProbes.catalog.partition { |name, _| !name.start_with?("load/") }
    assert_equal 112, loads.size
    assert loads.all? { |_, keys| keys.empty? }
    assert_equal 1_247, methods.size
    assert methods.all? { |_, keys| !keys.empty? }
    assert_equal 21_805, methods.flat_map(&:last).uniq.size
    assert_includes ApiProbes.select(["Array#collect"]).keys, "core/array/array_transforms"
  end

  def test_unknown_filter_does_not_expand_to_all
    assert_raises(ArgumentError) { ApiProbes.select(["undefined_probe"]) }
  end

  def test_ordinary_exit_different_bytes_and_nonzero_exit
    Dir.mktmpdir do |dir|
      assert_equal "ok", ApiProbes.run(dir, "cruby", [RbConfig.ruby, "-e", "puts 1"])
      assert_equal "diff", ApiProbes.run(dir, "flux", [RbConfig.ruby, "-e", "print 1"])
      assert_equal "exit1", ApiProbes.run(dir, "aot", [RbConfig.ruby, "-e", "puts 1; exit 1"])
    end
  end

  def test_workers_have_independent_directories_and_no_inherited_secrets
    Dir.mktmpdir do |dir|
      script = <<~'CODE'
        abort unless Dir.empty?(".") && Dir.pwd != ENV["HOME"] && Dir.pwd != ENV["TMPDIR"]
        abort if ENV.key?("PROBE_SECRET")
        File.write("sample", "local")
        abort unless STDIN.eof?
        puts :isolated
      CODE
      ENV["PROBE_SECRET"] = "example"
      %w[cruby flux].each do |engine|
        assert_equal "ok", ApiProbes.run(dir, engine, [RbConfig.ruby, "-e", script])
      end
    ensure
      ENV.delete("PROBE_SECRET")
    end
  end
end

class ProbeCommandTest < Minitest::Test
  def test_bad_filter_is_a_setup_error
    _, error, status = Open3.capture3(RbConfig.ruby, File.join(__dir__, "probes.rb"), "unknown_probe")
    assert_equal 2, status.exitstatus
    assert_includes error, "No probe for unknown_probe"
  end
end

class ProbeResultTest < Minitest::Test
  def test_missing_oracle_stops_the_probe_and_failed_build_skips_aot
    Dir.mktmpdir do |directory|
      name = "load/socket"
      [%w[exit1], %w[ok ok exit1]].each do |statuses|
        stages = []
        respond = lambda do |_, stage, *args, **options|
          stages << stage
          statuses.fetch(stages.size - 1)
        end
        FileUtils.mkdir_p("#{directory}/#{name}")
        FileUtils.touch(["#{directory}/#{name}/cruby.err", "#{directory}/#{name}/flux.err"])
        probe = ApiProbes.clone
        probe.define_singleton_method(:run, &respond)
        row = probe.compare(directory, name, [], "compiler", "flux")
        assert_equal %w[cruby flux compile].take(statuses.size), stages
        refute row.key?(:aot)
        assert_equal 2, ApiProbes.status(row)
      end
    end
  end

  def test_diff_and_success_have_different_status
    row = {cruby: "ok", flux: "ok", compile: "ok", aot: "ok"}
    assert_equal 0, ApiProbes.status(row)
    assert_equal 1, ApiProbes.status(row.merge(flux: "diff"))
    assert_equal 2, ApiProbes.status(row.merge(flux: "diff", aot: "exit1"))
  end
end

class RestrictedProbeTest < Minitest::Test
  def test_restricted_programs_require_explicit_selection
    refute ApiProbes.catalog.keys.any? { |name| name.start_with?("restricted/") }
    programs = ApiProbes.catalog(restricted: true)
    assert_equal 399, programs.size
    assert_equal 12_813, programs.values.flatten.uniq.size
    assert_equal ["restricted/startup/argf_read"],
                 ApiProbes.select(["ARGF.getc"], restricted: true).keys
    assert_raises(ArgumentError) { ApiProbes.select(["restricted/openssl"]) }
  end

  def test_restricted_worker_denies_fork
    Dir.mktmpdir do |dir|
      script = <<~'CODE'
        abort unless ENV["PATH"] == "/nonexistent"
        abort unless ENV["GEM_HOME"].start_with?(ENV["HOME"] + "/")
        abort unless ENV["BUNDLE_IGNORE_CONFIG"] == "1"
        begin
          pid = Process.fork { exit! }
          Process.wait(pid)
          abort "fork succeeded"
        rescue Errno::EPERM
          puts :denied
        end
      CODE
      command = [RbConfig.ruby, "--disable-gems", "-e", script]
      unless RUBY_PLATFORM.include?("darwin")
        assert_raises(RuntimeError) { ApiProbes.run(dir, "cruby", command, restricted: true) }
        return
      end
      assert_equal "ok", ApiProbes.run(dir, "cruby", command, restricted: true)
      assert_equal "denied\n", File.read("#{dir}/cruby.out")
    end
  end
end

class RestrictedGemsTest < Minitest::Test
  def test_restricted_programs_keep_installed_gems_without_a_gem_path_override
    return unless RUBY_PLATFORM.include?("darwin")
    previous = ENV.delete("GEM_PATH")
    begin
      Dir.mktmpdir do |dir|
        cmd = [RbConfig.ruby, "-e", "p Gem.path.include?(Gem.default_dir)"]
        assert_equal "ok", ApiProbes.run(dir, "cruby", cmd, restricted: true)
        assert_equal "true\n", File.read("#{dir}/cruby.out")
        assert_equal "ok", ApiProbes.run(dir, "cruby", cmd, restricted: true, startup: true)
        assert_equal "false\n", File.read("#{dir}/cruby.out")
      end
    ensure
      ENV["GEM_PATH"] = previous
    end
  end
end

class VisitorSourceTest < Minitest::Test
  def test_each_prism_visitor_has_static_calls_for_all_sample_nodes
    programs = ApiProbes.catalog(restricted: true)
    Dir.mktmpdir do |dir|
      %w[compiler dispatcher dot inspect mutation ripper visitor].each do |kind|
        name = "restricted/imports/prism_#{kind}"
        file = ApiProbes.source_path(name, dir)
        assert_equal dir, File.dirname(file)
        text = File.read(file)
        calls = text.scan(/visitor\.(visit_\w+_node)\(node\)/).flatten
        targets = programs.fetch(name).grep(/#visit_\w+_node$/).map { |m| m.split("#").last }
        assert_equal 151, calls.uniq.length
        assert_equal targets.sort, calls.sort
        assert Prism.parse(text).success?
      end
    end
  end
end

class ProbeTimeoutTest < Minitest::Test
  def test_only_parameter_generation_gets_a_longer_run_budget
    assert_equal 180, ApiProbes.runtime_seconds("restricted/openssl/generated_dh")
    assert_equal 20, ApiProbes.runtime_seconds("restricted/openssl/requests")
    assert_equal 20, ApiProbes.runtime_seconds("load/socket")
  end
end

class RestrictedWriteTest < Minitest::Test
  def test_restricted_workers_can_only_write_inside_the_worker_directory
    return unless RUBY_PLATFORM.include?("darwin")

    Dir.mktmpdir do |dir|
      outside = File.join(dir, "outside")
      code = <<~'CODE'
        File.write("local", "allowed")
        begin
          File.write(ARGV.fetch(0), "outside")
          abort "unexpected write"
        rescue Errno::EPERM, Errno::EACCES
          puts File.read("local")
        end
      CODE
      cmd = [RbConfig.ruby, "--disable-gems", "-e", code, outside]
      assert_equal "ok", ApiProbes.run(dir, "cruby", cmd, restricted: true)
      assert_equal "allowed\n", File.read("#{dir}/cruby.out")
      refute File.exist?(outside)
    end
  end
end

class StartupModeTest < Minitest::Test
  def test_argf_and_env_disable_gems_without_losing_frozen_literals
    Dir.mktmpdir do |root|
      %w[argf_read env_changes].each do |file|
        command = nil
        probe = ApiProbes.clone
        probe.define_singleton_method(:run) do |dir, stage, cmd, **options|
          command = cmd
          "exit1"
        end
        probe.compare(root, "restricted/startup/#{file}", [], "compiler", "flux")
        output, status = Open3.capture2(*command[0...-1], "-e", 'p ["".frozen?, defined?(Gem)]')
        assert status.success?
        assert_equal "[true, nil]\n", output
      end
    end
  end
end
