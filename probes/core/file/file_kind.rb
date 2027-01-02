# targets: File.exist? File.empty? File.file? File.directory? File.symlink? File.blockdev? File.chardev? File.pipe? File.socket? File.ftype
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken", "missing"].each do |path|
  p [path, File.exist?(path), File.empty?(path), File.file?(path), File.directory?(path)]
  p [path, File.symlink?(path), File.blockdev?(path), File.chardev?(path), File.pipe?(path)]
  p [path, File.socket?(path)]
  p [:kind, File.ftype(path)] unless path.to_s == "missing"
end
