# targets: FileTest.exist? FileTest.empty? FileTest.file? FileTest.directory? FileTest.symlink? FileTest.blockdev? FileTest.chardev? FileTest.pipe? FileTest.socket?
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken", "missing"].each do |path|
  p [path, FileTest.exist?(path), FileTest.empty?(path), FileTest.file?(path), FileTest.directory?(path)]
  p [path, FileTest.symlink?(path), FileTest.blockdev?(path), FileTest.chardev?(path), FileTest.pipe?(path)]
  p [path, FileTest.socket?(path)]
end
