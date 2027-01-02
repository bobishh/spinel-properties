# targets: Zlib::GzipFile::Error#input Zlib::GzipFile::Error#inspect
require "stringio"
require "zlib"
begin
  Zlib::GzipReader.new(StringIO.new("not gzip"))
rescue Zlib::GzipFile::Error => e
  p [e.input,e.inspect]
end
