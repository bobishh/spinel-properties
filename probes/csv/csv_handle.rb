# targets: CSV#binmode CSV#binmode? CSV#close_read CSV#close_write CSV#external_encoding CSV#fsync CSV#internal_encoding CSV#isatty CSV#path CSV#pid CSV#pos CSV#pos= CSV#seek CSV#stat CSV#sync CSV#sync= CSV#tell CSV#to_i CSV#to_io CSV#truncate CSV#tty? CSV#fileno
require "csv"
CSV.open("rows", "w+") do |c|
  c.binmode
  c.sync = true
  c << ["x", "y"]
  p [:file, c.path, c.stat.size, c.pid, c.isatty, c.tty?, c.fileno == c.to_i, c.to_io.class]
  p [:mode, c.binmode?, c.external_encoding, c.internal_encoding, c.sync, c.fsync]
  p [:location, c.pos, c.seek(1), c.tell]
  c.pos = 0
  p [:start, c.tell, c.truncate(2), c.stat.size]
end
r = CSV.open("rows", "r")
p [:read, r.close_read, r.closed?]
w = CSV.open("rows", "w")
p [:write, w.close_write, w.closed?]
