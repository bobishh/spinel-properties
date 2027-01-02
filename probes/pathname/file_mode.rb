# targets: File.chmod File#chmod Pathname#chmod File#flock
require "pathname"
File.write("x", "")
x = Pathname.new("x")
p [:owner, File.chmod(0600, "x"), x.stat.mode & 0777]
File.open("x", "r+") do |io|
  p [:lock, io.flock(File::LOCK_EX | File::LOCK_NB)]
  p [:mode, io.chmod(0400), io.stat.mode & 0777]
  p [:unlock, io.flock(File::LOCK_UN)]
end
p [:restore, x.chmod(0600), x.stat.mode & 0777]
