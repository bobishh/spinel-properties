# targets: File::Stat#blksize File::Stat#blocks File::Stat#dev File::Stat#dev_major File::Stat#dev_minor File::Stat#gid File::Stat#ino File::Stat#inspect File::Stat#mode File::Stat#nlink File::Stat#rdev File::Stat#rdev_major File::Stat#rdev_minor File::Stat#uid
File.write("x", "abc")
before = File.stat("x")
File.link("x", "alias")
File.write("y", "")
s = File.stat("alias")
other = File.stat("y")
p [:identity, s.ino == before.ino, s.ino == other.ino, before.nlink, s.nlink]
p [:mode, s.mode == before.mode, s.uid == other.uid, s.gid == other.gid]
p [:device, s.dev == other.dev, s.dev_major == other.dev_major, s.dev_minor == other.dev_minor]
p [:special, s.rdev == 0, s.rdev_major, s.rdev_minor]
p [:storage, s.blocks >= 0, s.blksize > 0, s.inspect.include?("size=3")]
