# targets: FileUtils#ruby FileUtils#sh Rake::Application#dynamic_width Rake::Application#dynamic_width_stty Rake::Application#dynamic_width_tput Rake::Win32.win32_system_dir
require "rake"
require "stringio"
class WidthProbe < Rake::Application
  public :dynamic_width, :dynamic_width_stty, :dynamic_width_tput
  def `(command)
    case command
    when /stty/ then "28 96"
    when /tput/ then "72"
    else raise "unexpected terminal command"
    end
  end
end
app = WidthProbe.new
p [app.dynamic_width, app.dynamic_width_stty, app.dynamic_width_tput]
ENV["HOME"] = "C:\\Example"
p Rake::Win32.win32_system_dir
out = StringIO.new
old = $stderr
begin
  $stderr = out
  tools = Object.new.extend(FileUtils)
  tools.sh("sample", "arg", noop: true, verbose: true)
  tools.ruby("sample.rb", noop: true, verbose: true)
ensure
  $stderr = old
end
p out.string.lines.map { |line| line.split.last }
