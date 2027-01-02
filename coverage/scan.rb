require "json"
require "open3"
require "tmpdir"

dir, output = ARGV
data = {}
env = {"TZ" => "UTC", "RUBYOPT" => "-EUTF-8",
       "LC_ALL" => RUBY_PLATFORM.include?("darwin") ? "en_US.UTF-8" : "C.UTF-8"}
Dir.mktmpdir do |temp|
  File.foreach(File.join(dir, "index.tsv"), chomp: true) do |line|
    suite, family, seed, amount = line.split("\t")
    raise "Duplicate family #{family}" if data.key?(family)
    count = Integer(amount)
    inputs = File.read(File.join(dir, "#{family}.txt"))
    unless count.positive? && inputs.lines.size == count && inputs.end_with?("\n")
      raise "#{family}: expected #{count} complete requests"
    end
    src = File.expand_path("#{suite}.rb", dir)
    result = File.join(temp, "#{family}.json")
    out, err, status = Open3.capture3(env, RbConfig.ruby, "--enable-frozen-string-literal",
                                     File.join(__dir__, "trace.rb"), src, result, stdin_data: inputs)
    unless status.success? && out.lines.size == count && out.end_with?("\n")
      raise "#{family}: #{status}, expected #{count} complete replies, got #{out.lines.size}. #{err[-800..] || err}"
    end
    plain, err, status = Open3.capture3(env, RbConfig.ruby, "--enable-frozen-string-literal", src, stdin_data: inputs)
    raise "#{family}: plain worker failed. #{err[-800..] || err}" unless status.success?
    raise "#{family}: tracing changed worker replies" unless out == plain
    trace = JSON.parse(File.read(result))
    raise "#{family}: expected #{count} traced requests" unless trace.fetch("samples") == count
    data[family] = trace.merge("suite" => suite, "seed" => Integer(seed))
  end
end
raise "Empty export" if data.empty?
File.write(output, JSON.generate(data))
puts "#{data.size} families traced"
