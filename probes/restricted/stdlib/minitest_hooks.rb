# targets: Minitest.after_run Minitest.autorun Minitest.load_plugins
ENV["MT_CPU"] = "1"
ENV["MT_NO_PLUGINS"] = "1"
require "minitest"
require "stringio"
require "tmpdir"
Dir.mktmpdir do |root|
  Gem.use_paths(root, [root])
  previous = $LOAD_PATH.dup
  begin
    $LOAD_PATH.replace([root])
    Minitest.load_plugins
    p Minitest.extensions.empty?
  ensure
    $LOAD_PATH.replace(previous)
  end
end
ARGV.replace(["--seed", "17"])
output = $stdout
$stdout = StringIO.new
Minitest.after_run do
  output.puts [$stdout.string.include?("0 runs"), Minitest.seed].inspect
end
Minitest.autorun
