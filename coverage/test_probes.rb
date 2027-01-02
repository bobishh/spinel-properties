# frozen_string_literal: true

require "open3"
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
