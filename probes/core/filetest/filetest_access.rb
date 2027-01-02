# targets: FileTest.readable? FileTest.readable_real? FileTest.writable? FileTest.writable_real? FileTest.executable? FileTest.executable_real? FileTest.owned? FileTest.grpowned? FileTest.world_readable? FileTest.world_writable? FileTest.setuid? FileTest.setgid? FileTest.sticky?
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken", "missing"].each do |path|
  p [path, FileTest.readable?(path), FileTest.readable_real?(path), FileTest.writable?(path), FileTest.writable_real?(path)]
  p [path, FileTest.executable?(path), FileTest.executable_real?(path), FileTest.owned?(path), FileTest.grpowned?(path)]
  p [path, FileTest.world_readable?(path), FileTest.world_writable?(path), FileTest.setuid?(path), FileTest.setgid?(path)]
  p [path, FileTest.sticky?(path)]
end
