# targets: Pathname#exist? Pathname#empty? Pathname#file? Pathname#directory? Pathname#symlink? Pathname#blockdev? Pathname#chardev? Pathname#pipe? Pathname#socket? Pathname#ftype
require "pathname"
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken", "missing"].each do |path|
  path = Pathname.new(path)
  p [path, path.exist?, path.empty?, path.file?, path.directory?]
  p [path, path.symlink?, path.blockdev?, path.chardev?, path.pipe?]
  p [path, path.socket?]
  p [:kind, path.ftype] unless path.to_s == "missing"
end
