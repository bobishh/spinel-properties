# targets: Tempfile#binmode Tempfile#binmode? Tempfile#external_encoding Tempfile#internal_encoding Tempfile#sync= Tempfile#sync Tempfile#syswrite Tempfile#sysseek Tempfile#sysread Tempfile#pwrite Tempfile#pread Tempfile#read_nonblock Tempfile#write_nonblock Tempfile#set_encoding_by_bom Tempfile#set_encoding
require "tempfile"
f = Tempfile.new("bytes", ".")
begin
  f.binmode
  p [f.binmode?, f.external_encoding.name, f.internal_encoding]
  f.sync = true
  p [f.sync, f.syswrite("abc123"), f.sysseek(1), f.sysread(2)]
  p [f.pwrite("XY", 2), f.pread(5, 1)]
  f.rewind
  p f.read_nonblock(3)
  f.seek(0, IO::SEEK_END)
  p f.write_nonblock("z")
  f.rewind
  p f.read
  f.reopen(f.path, "wb+")
  f.write("\xEF\xBB\xBFsample".b)
  f.rewind
  p f.set_encoding_by_bom&.name
  p f.read
  f.set_encoding(Encoding::UTF_8)
  p f.external_encoding.name
ensure
  f.close!
end
