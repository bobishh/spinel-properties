# targets: Tempfile#closed? Tempfile#isatty Tempfile#tty? Tempfile#pid Tempfile#to_path Tempfile#__getobj__ Tempfile#to_io Tempfile#to_i Tempfile#fileno Tempfile#hash Tempfile#__setobj__ Tempfile#<=> Tempfile#autoclose? Tempfile#close_on_exec? Tempfile#autoclose= Tempfile#close_on_exec= Tempfile#fcntl Tempfile#timeout= Tempfile#timeout Tempfile#advise Tempfile#pathconf Tempfile#flock Tempfile#chmod Tempfile#chown Tempfile#fdatasync Tempfile#fsync Tempfile#stat Tempfile#lstat Tempfile#atime Tempfile#mtime Tempfile#ctime Tempfile#birthtime
require "tempfile"
require "fcntl"
require "etc"
file = Tempfile.new("meta", ".")
begin
  p [file.closed?, file.isatty, file.tty?, file.pid, file.to_path == file.path]
  io = file.__getobj__
  p [file.to_io.equal?(io), file.to_i == file.fileno, file.hash.is_a?(Integer)]
  file.__setobj__(io)
  p [file.__getobj__.equal?(io), (file <=> file)]
  p [file.autoclose?, file.close_on_exec?]
  file.autoclose = true
  file.close_on_exec = true
  p [file.autoclose?, file.close_on_exec?, (file.fcntl(Fcntl::F_GETFD) & Fcntl::FD_CLOEXEC) != 0]
  file.timeout = 1
  p file.timeout
  file.timeout = nil
  p file.advise(:normal)
  p [file.pathconf(Etc::PC_NAME_MAX) > 0, file.flock(File::LOCK_EX | File::LOCK_NB)]
  p file.flock(File::LOCK_UN)
  p [file.chmod(0600), file.chown(-1, -1)]
  file.write("red")
  p [file.fdatasync, file.fsync]
  p [file.stat.size, file.lstat.size, file.stat.mode & 0777]
  p [file.atime, file.mtime, file.ctime, file.birthtime].map { |v| v.is_a?(Time) }
ensure
  file.close!
end
