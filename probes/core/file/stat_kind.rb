# targets: File::Stat#file? File::Stat#directory? File::Stat#symlink? File::Stat#blockdev? File::Stat#chardev? File::Stat#pipe? File::Stat#socket? File::Stat#ftype
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken"].each do |path|
  s = File.lstat(path)
  p [path, s.file?, s.directory?, s.symlink?, s.blockdev?]
  p [path, s.chardev?, s.pipe?, s.socket?]
  p [:kind, s.ftype]
end
