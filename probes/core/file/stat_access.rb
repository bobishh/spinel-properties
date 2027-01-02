# targets: File::Stat#readable? File::Stat#readable_real? File::Stat#writable? File::Stat#writable_real? File::Stat#executable? File::Stat#executable_real? File::Stat#owned? File::Stat#grpowned? File::Stat#world_readable? File::Stat#world_writable? File::Stat#setuid? File::Stat#setgid? File::Stat#sticky?
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken"].each do |path|
  s = File.lstat(path)
  p [path, s.readable?, s.readable_real?, s.writable?, s.writable_real?]
  p [path, s.executable?, s.executable_real?, s.owned?, s.grpowned?]
  p [path, s.world_readable?, s.world_writable?, s.setuid?, s.setgid?]
  p [path, s.sticky?]
end
