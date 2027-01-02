# targets: Dir.mktmpdir Dir::Tmpname.create
require "tmpdir"
name = Dir.mktmpdir("local", ".") do |path|
  p [:owned, File.dirname(path) == ".", Dir.empty?(path)]
  path
end
p [:cleanup, Dir.exist?(name)]
Dir::Tmpname.create(["local", ".tmp"], ".") do |path|
  p [:candidate, File.dirname(path) == ".", path.end_with?(".tmp"), File.exist?(path)]
end
