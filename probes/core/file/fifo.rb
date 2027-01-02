# targets: File.mkfifo
name = "fixture.fifo"
p [:created, File.mkfifo(name, 0600), File.pipe?(name), File.file?(name)]
begin
  File.mkfifo(name)
rescue Errno::EEXIST => e
  p [:duplicate, e.class]
end
File.unlink(name)
p [:removed, File.exist?(name)]
