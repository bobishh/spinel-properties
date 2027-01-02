# frozen_string_literal: true

require "digest"
require "fileutils"
require "json"
require "rbconfig"
require "tmpdir"
require_relative "prism_visitors"

# Each API program owns its declarations. A target is not an assertion that
# the program reached it, particularly after a failure in a required library.
module ApiProbes
  FLAGS = %w[--int-overflow=promote -O 0].freeze
  ROOT = File.expand_path("../probes", __dir__)
  module_function

  def source_path(name, dir)
    file = "#{ROOT}/#{name}.rb"
    return file if File.file?(file)
    generated = File.join(dir, File.basename(file))
    File.write(generated, PrismVisitors.expand(File.read(file + ".in")))
    generated
  end

  def catalog(restricted: false)
    @catalogs ||= {}
    @catalogs[restricted] ||= Dir["#{ROOT}/**/*.{rb,rb.in}"].sort.filter_map do |file|
      next unless file.start_with?("#{ROOT}/restricted/") == restricted
      key = file.delete_prefix(ROOT + "/").delete_suffix(".in").delete_suffix(".rb")
      source = File.read(file)
      source = PrismVisitors.expand(source) if file.end_with?(".in")
      targets = source[/^# targets: (.*)$/, 1].to_s.split
      raise "Missing targets in #{file}" if targets.empty? && !key.start_with?("load/")
      [key, targets]
    end.to_h
  end

  def select(filters, restricted: false)
    available = catalog(restricted:)
    return available if filters.empty?
    filters.each_with_object({}) do |filter, selected|
      matches = available.select do |key, targets|
        key == filter || key.start_with?(filter + "/") || targets.include?(filter)
      end
      raise ArgumentError, "No probe for #{filter}" if matches.empty?
      selected.merge!(matches)
    end
  end

  def isolated(command, restricted: false, root: nil)
    if restricted && !RUBY_PLATFORM.include?("darwin")
      raise "Restricted probes require macOS sandbox-exec with process-fork denied"
    end
    case RUBY_PLATFORM
    when /darwin/
      policy = "(version 1)(allow default)(deny network*)"
      args = ["/usr/bin/sandbox-exec"]
      if restricted
        args.push("-D", "ROOT=#{File.realpath(root)}")
        policy += '(deny process-fork)(deny file-write*)' \
                  '(allow file-write* (subpath (param "ROOT")) (literal "/dev/null"))'
      end
      [*args, "-p", policy, *command]
    when /linux/
      ["unshare", "--user", "--map-root-user", "--net", "--", *command]
    else
      raise "No network isolation configured for #{RUBY_PLATFORM}"
    end
  end

  def runtime_seconds(name)
    # Fresh DH parameters have variable generation time even on the same machine.
    name == "restricted/openssl/generated_dh" ? 180 : 20
  end

  def run(dir, stage, command, box: false, restricted: false, startup: false, seconds: 20)
    Dir.mktmpdir("worker-") do |root|
      %w[home tmp work].each { |name| Dir.mkdir(File.join(root, name)) }
      env = ENV.to_h.slice("PATH", "GEM_HOME", "GEM_PATH")
      env.update("HOME" => "#{root}/home", "TMPDIR" => "#{root}/tmp", "TZ" => "UTC",
                 "LC_ALL" => RUBY_PLATFORM.include?("darwin") ? "en_US.UTF-8" : "C.UTF-8",
                 "FLUXPINEL_CACHE" => "#{root}/cache")
      env["RUBY_BOX"] = "1" if box
      if stage == "compile"
        env.merge!(ENV.to_h.slice("LIBRARY_PATH", "CPATH"))
      end
      if restricted
        gems = File.join(env.fetch("HOME"), "gems")
        env["GEM_HOME"] = gems
        env["GEM_PATH"] = [gems, (env.fetch("GEM_PATH") { Gem.default_dir } unless startup)].compact.join(File::PATH_SEPARATOR)
        env["BUNDLE_IGNORE_CONFIG"] = "1"
        command = ["/usr/bin/env", "PATH=/nonexistent", *command]
      end
      command = isolated(command, restricted:, root:)
      command.unshift("timeout", "-k", "2", seconds.to_s) unless stage == "compile"
      pid = Process.spawn(env, *command, unsetenv_others: true, chdir: "#{root}/work", in: File::NULL,
                          out: "#{dir}/#{stage}.out", err: "#{dir}/#{stage}.err")
      result = Process.wait2(pid).last
      return "exit#{result.exitstatus || -result.termsig}" unless result.success?
      return "ok" if stage == "compile"
      return "empty" if stage == "cruby" && File.empty?("#{dir}/cruby.out")
      FileUtils.compare_file("#{dir}/cruby.out", "#{dir}/#{stage}.out") ? "ok" : "diff"
    end
  end

  def compare(root, name, targets, aot, flux)
    dir = File.join(root, name)
    FileUtils.mkdir_p(dir)
    file = source_path(name, dir)
    options = {seconds: runtime_seconds(name), box: name.start_with?("ruby_box/"), restricted: name.start_with?("restricted/"),
               startup: name.start_with?("restricted/startup/")}
    ruby = [RbConfig.ruby]
    ruby << "--disable-all" if name.match?(%r{\Arestricted/startup/(argf|env)_})
    row = {name:, targets:, sha256: Digest::SHA256.file(file).hexdigest}
    row[:cruby] = run(dir, "cruby", [*ruby, "--enable-frozen-string-literal", file], **options)
    if row[:cruby] == "ok"
      row[:flux] = run(dir, "flux", [flux, file], **options)
      Dir.mktmpdir("program-") do |bin|
        app = "#{bin}/app"
        row[:compile] = run(dir, "compile", [aot, *FLAGS, file, "-o", app])
        row[:aot] = run(dir, "aot", [app], **options) if row[:compile] == "ok"
      end
      %i[flux aot].each do |engine|
        next unless row[engine]
        row[:"#{engine}_stderr_equal"] = FileUtils.compare_file("#{dir}/cruby.err", "#{dir}/#{engine}.err")
      end
    end
    row
  end

  def status(row)
    outcomes = row.values_at(:cruby, :flux, :compile, :aot)
    return 2 unless outcomes.all? { |value| %w[ok diff].include?(value) }
    outcomes.include?("diff") ? 1 : 0
  end

  def main(args)
    args = args.dup
    restricted = !!args.delete("--restricted")
    list = args.first == "--list"
    selected = select(list ? args.drop(1) : args, restricted:)
    if list
      selected.each { |name, targets| puts [name, *targets].join("\t") }
      return 0
    end
    aot, flux = %w[AOT FLUXPINEL].map { |key| File.realpath(ENV.fetch(key)) }
    runner = File.join(ENV.fetch("CARGO_TARGET_DIR", File.expand_path("../target", __dir__)),
                       "release", "spinel-properties")
    jobs = Integer(ENV.fetch("JOBS", "1"))
    raise "JOBS must be positive" unless jobs.positive?
    Dir.mktmpdir do |root|
      raise "Worker isolation unavailable" unless system(*isolated(["/usr/bin/true"], restricted:, root:))
    end
    versions = IO.popen({"RUBY" => RbConfig.ruby}, [runner, "--check-versions"], &:read)
    raise "Fluxpinel target check failed" unless $?.success?
    versions << IO.popen([aot, "--version"], &:read)
    raise "AOT version check failed" unless $?.success?
    reports = File.expand_path(ENV.fetch("REPORTS", "reports"))
    FileUtils.mkdir_p(reports)
    root = Dir.mktmpdir("api-", reports)
    File.write("#{root}/versions.txt", versions + "AOT flags #{FLAGS.join(' ')}\n")
    puts root, versions
    queue = Queue.new
    selected.each { |pair| queue << pair }
    queue.close
    mutex = Mutex.new
    status = 0
    File.open("#{root}/results.jsonl", "w") do |results|
      results.sync = true
      Array.new([jobs, selected.length].min) do
        Thread.new do
          while (pair = queue.pop)
            row = compare(root, *pair, aot, flux)
            outcomes = row.values_at(:cruby, :flux, :compile, :aot)
            code = status(row)
            mutex.synchronize do
              results.puts JSON.generate(row)
              puts [row[:name], *outcomes].join("\t")
              status = [status, code].max
            end
          end
        end
      end.each(&:value)
    end
    status
  end
end

if __FILE__ == $PROGRAM_NAME
  begin
    exit ApiProbes.main(ARGV)
  rescue StandardError => error
    warn error.message
    exit 2
  end
end
