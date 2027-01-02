# targets: Pathname#readable? Pathname#readable_real? Pathname#writable? Pathname#writable_real? Pathname#executable? Pathname#executable_real? Pathname#owned? Pathname#grpowned? Pathname#world_readable? Pathname#world_writable? Pathname#setuid? Pathname#setgid? Pathname#sticky?
require "pathname"
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "folder", "broken", "missing"].each do |path|
  path = Pathname.new(path)
  p [path, path.readable?, path.readable_real?, path.writable?, path.writable_real?]
  p [path, path.executable?, path.executable_real?, path.owned?, path.grpowned?]
  p [path, path.world_readable?, path.world_writable?, path.setuid?, path.setgid?]
  p [path, path.sticky?]
end
