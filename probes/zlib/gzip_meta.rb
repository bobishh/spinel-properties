# targets: Zlib::GzipFile#close Zlib::GzipFile#closed? Zlib::GzipFile#comment Zlib::GzipFile#crc Zlib::GzipFile#finish Zlib::GzipFile#level Zlib::GzipFile#mtime Zlib::GzipFile#orig_name Zlib::GzipFile#os_code Zlib::GzipFile#sync Zlib::GzipFile#sync= Zlib::GzipFile#to_io Zlib::GzipFile.wrap
require "zlib"
require "stringio"
io = StringIO.new
g = Zlib::GzipWriter.new(io)
g.mtime = 0
g.orig_name = "in"
g.comment = "note"
g.sync = true
g.write("abc")
p [:write, g.sync, g.to_io == io, g.level, g.os_code.is_a?(Integer)]
p [:finish, g.finish.equal?(io), g.closed?, io.closed?]
io.rewind
r = Zlib::GzipReader.new(io)
p [:read, r.orig_name, r.comment, r.mtime.to_i, r.read, r.crc]
r.close
p [:close, r.closed?, io.closed?]
other = StringIO.new
Zlib::GzipWriter.wrap(other) { |w| w << "" }
p [:wrap, other.closed?]
