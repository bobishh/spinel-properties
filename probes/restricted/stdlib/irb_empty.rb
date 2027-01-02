# targets: IRB.start
require "irb"
require "tmpdir"
ENV["TERM"] = "dumb"
Dir.mktmpdir do |root|
  file = File.join(root, "empty.rb")
  File.write(file, "")
  ARGV.replace(["-f", "--noprompt", file])
  IRB.start
  p IRB.CurrentContext.io.eof?
end
