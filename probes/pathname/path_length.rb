# targets: Pathname#size Pathname#size? Pathname#zero?
require "pathname"
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "broken", "missing"].each do |path|
  path = Pathname.new(path)
  p [path, path.size?, path.zero?]
  begin
    p [:size, path.size]
  rescue Errno::ENOENT => e
    p [:size, e.class]
  end
end
