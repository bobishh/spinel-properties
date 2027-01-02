# frozen_string_literal: true

require "digest"
require "fileutils"
require "json"
require "rbconfig"
require "tmpdir"

# Each API program owns its declarations. A target is not an assertion that
# the program reached it, particularly after a failure in a required library.
module ApiProbes
  FLAGS = %w[--int-overflow=promote -O 0].freeze
  ROOT = File.expand_path("../probes", __dir__)
  module_function

  def catalog
    @catalog ||= Dir["#{ROOT}/**/*.rb"].sort.to_h do |file|
      key = file.delete_prefix(ROOT + "/").delete_suffix(".rb")
      targets = File.read(file)[/^# targets: (.*)$/, 1].to_s.split
      raise "Missing targets in #{file}" if targets.empty? && !key.start_with?("load/")
      [key, targets]
    end
  end

  def select(filters)
    return catalog if filters.empty?
    filters.each_with_object({}) do |filter, selected|
      matches = catalog.select do |key, targets|
        key == filter || key.start_with?(filter + "/") || targets.include?(filter)
      end
      raise ArgumentError, "No probe for #{filter}" if matches.empty?
      selected.merge!(matches)
    end
  end

  def isolated(command)
    case RUBY_PLATFORM
    when /darwin/
      ["/usr/bin/sandbox-exec", "-p", "(version 1)(allow default)(deny network*)", *command]
    when /linux/
      ["unshare", "--user", "--map-root-user", "--net", "--", *command]
    else
      raise "No network isolation configured for #{RUBY_PLATFORM}"
    end
  end

  def run(dir, stage, command, box: false)
    Dir.mktmpdir("worker-") do |root|
      %w[home tmp work].each { |name| Dir.mkdir(File.join(root, name)) }
      env = ENV.to_h.slice("PATH", "GEM_HOME", "GEM_PATH")
      env.update("HOME" => "#{root}/home", "TMPDIR" => "#{root}/tmp", "TZ" => "UTC",
                 "LC_ALL" => RUBY_PLATFORM.include?("darwin") ? "en_US.UTF-8" : "C.UTF-8",
                 "FLUXPINEL_CACHE" => "#{root}/cache")
      env["RUBY_BOX"] = "1" if box
      seconds = stage == "compile" ? "180" : "20"
      pid = Process.spawn(env, "timeout", "-k", "2", seconds, *isolated(command),
                          unsetenv_others: true, chdir: "#{root}/work", in: File::NULL,
                          out: "#{dir}/#{stage}.out", err: "#{dir}/#{stage}.err")
      result = Process.wait2(pid).last
      return "exit#{result.exitstatus || -result.termsig}" unless result.success?
      return "ok" if stage == "compile"
      return "empty" if stage == "cruby" && File.empty?("#{dir}/cruby.out")
      FileUtils.compare_file("#{dir}/cruby.out", "#{dir}/#{stage}.out") ? "ok" : "diff"
    end
  end

  def compare(root, name, targets, aot, flux)
    file = "#{ROOT}/#{name}.rb"
    dir = File.join(root, name)
    FileUtils.mkdir_p(dir)
    box = name.start_with?("ruby_box/")
    row = {name:, targets:, sha256: Digest::SHA256.file(file).hexdigest}
    row[:cruby] = run(dir, "cruby", [RbConfig.ruby, "--enable-frozen-string-literal", file], box:)
    if row[:cruby] == "ok"
      row[:flux] = run(dir, "flux", [flux, file], box:)
      Dir.mktmpdir("program-") do |bin|
        app = "#{bin}/app"
        row[:compile] = run(dir, "compile", [aot, *FLAGS, file, "-o", app])
        row[:aot] = run(dir, "aot", [app], box:) if row[:compile] == "ok"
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
    list = args.first == "--list"
    selected = select(list ? args.drop(1) : args)
    if list
      selected.each { |name, targets| puts [name, *targets].join("\t") }
      return 0
    end
    aot, flux = %w[AOT FLUXPINEL].map { |key| File.realpath(ENV.fetch(key)) }
    runner = File.join(ENV.fetch("CARGO_TARGET_DIR", File.expand_path("../target", __dir__)),
                       "release", "spinel-properties")
    jobs = Integer(ENV.fetch("JOBS", "1"))
    raise "JOBS must be positive" unless jobs.positive?
    raise "Network isolation unavailable" unless system(*isolated(["/usr/bin/true"]))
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
