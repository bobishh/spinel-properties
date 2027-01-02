# targets: Zlib.adler32 Zlib.adler32_combine Zlib.crc32 Zlib.crc32_combine Zlib.crc_table Zlib.deflate Zlib.gunzip Zlib.gzip Zlib.inflate Zlib.zlib_version
require "zlib"
p [:metadata, Zlib.crc_table.length, Zlib.zlib_version.is_a?(String)]
["", "a", "é"].each do |b|
  p [:crc, Zlib.crc32("x" + b), Zlib.crc32_combine(Zlib.crc32("x"), Zlib.crc32(b), b.bytesize)]
  p [:adler, Zlib.adler32("x" + b), Zlib.adler32_combine(Zlib.adler32("x"), Zlib.adler32(b), b.bytesize)]
  p [:round, Zlib.inflate(Zlib.deflate(b)).bytes, Zlib.gunzip(Zlib.gzip(b)).bytes]
end
