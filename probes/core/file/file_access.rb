# targets: File.readable? File.readable_real? File.writable? File.writable_real? File.executable? File.executable_real? File.owned? File.grpowned? File.world_readable? File.world_writable? File.setuid? File.setgid? File.sticky?
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken", "missing"].each do |path|
  p [path, File.readable?(path), File.readable_real?(path), File.writable?(path), File.writable_real?(path)]
  p [path, File.executable?(path), File.executable_real?(path), File.owned?(path), File.grpowned?(path)]
  p [path, File.world_readable?(path), File.world_writable?(path), File.setuid?(path), File.setgid?(path)]
  p [path, File.sticky?(path)]
end
