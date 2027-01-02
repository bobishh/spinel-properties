# targets: Gem::Package::TarHeader#update_checksum Gem::Package::TarHeader#full_name Gem::Package::TarHeader#checksum Gem::Package::TarHeader#devmajor Gem::Package::TarHeader#devminor Gem::Package::TarHeader#empty? Gem::Package::TarHeader#gid Gem::Package::TarHeader#gname Gem::Package::TarHeader#linkname Gem::Package::TarHeader#magic Gem::Package::TarHeader#mode Gem::Package::TarHeader#mtime Gem::Package::TarHeader#name Gem::Package::TarHeader#prefix Gem::Package::TarHeader#size Gem::Package::TarHeader#typeflag Gem::Package::TarHeader#uid Gem::Package::TarHeader#uname Gem::Package::TarHeader#version Gem::Package::TarHeader#to_s Gem::Package::TarHeader.from Gem::Package::TarHeader#== Gem::Package::TarHeader.strict_oct Gem::Package::TarHeader.oct_or_256based Gem::Package::TarWriter.new Gem::Package::TarWriter#check_closed Gem::Package::TarWriter#split_name Gem::Package::TarWriter#mkdir Gem::Package::TarWriter#add_file Gem::Package::TarWriter::RestrictedStream#write Gem::Package::TarWriter#add_file_simple Gem::Package::TarWriter::BoundedStream#limit Gem::Package::TarWriter::BoundedStream#write Gem::Package::TarWriter::BoundedStream#written Gem::Package::TarWriter#add_symlink Gem::Package::TarWriter#flush Gem::Package::TarWriter#close Gem::Package::TarWriter#closed? Gem::Package::TarReader.new Gem::Package::TarReader#io Gem::Package::TarReader#each Gem::Package::TarReader::Entry#full_name Gem::Package::TarReader::Entry#size Gem::Package::TarReader::Entry#length Gem::Package::TarReader::Entry#header Gem::Package::TarReader::Entry#directory? Gem::Package::TarReader::Entry#symlink? Gem::Package::TarReader::Entry#file? Gem::Package::TarReader#rewind Gem::Package::TarReader#each_entry Gem::Package::TarReader#seek Gem::Package::TarReader::Entry#read Gem::Package::TarReader#close Gem::Package::TarReader::Entry.open Gem::Package::TarReader::Entry#check_closed Gem::Package::TarReader::Entry#getc Gem::Package::TarReader::Entry#pos Gem::Package::TarReader::Entry#bytes_read Gem::Package::TarReader::Entry#readpartial Gem::Package::TarReader::Entry#pos= Gem::Package::TarReader::Entry#seek Gem::Package::TarReader::Entry#eof? Gem::Package::TarReader::Entry#rewind Gem::Package::TarReader::Entry#close Gem::Package::TarReader::Entry#closed?
require "rubygems"
require "rubygems/package"
require "stringio"
pkg = Gem::Package
h = pkg::TarHeader.new(name:"file",prefix:"lib",mode:0644,size:7,mtime:123)
h.update_checksum
p h.full_name,h.checksum,h.devmajor,h.devminor,h.empty?,h.gid,h.gname,h.linkname,h.magic,h.mode,h.mtime,h.name,h.prefix,h.size,h.typeflag,h.uid,h.uname,h.version
header = pkg::TarHeader.from(StringIO.new(h.to_s))
p header == header.dup,header.full_name,pkg::TarHeader.strict_oct(+" 0755 "),pkg::TarHeader.oct_or_256based("\x80\x00\x00\x00\x00\x00\x00\x03".b)
begin
  pkg::TarHeader.strict_oct(+"89")
rescue ArgumentError => ex
  p ex.message
end
buf = StringIO.new
writer = pkg::TarWriter.new(buf)
writer.check_closed
p writer.split_name("lib/"+"f"*99)
writer.mkdir("lib",0755)
writer.add_file("lib/file",0644,123) { |stream| p stream.write("abcdefg") }
writer.add_file_simple("lib/empty",0644,3) do |stream|
  p stream.limit,stream.write("ok"),stream.written
end
writer.add_symlink("link","lib/file",0777)
writer.flush
writer.close
p writer.closed?
buf.rewind
reader = pkg::TarReader.new(buf)
p reader.io.equal?(buf)
reader.each do |entry|
  p entry.full_name,entry.size,entry.length,entry.header.mode,entry.directory?,entry.symlink?,entry.file?
end
reader.rewind
reader.each_entry { |entry| p entry.full_name }
reader.rewind
reader.seek("lib/file") { |entry| p entry.read }
reader.close
entry = pkg::TarReader::Entry.open(header,StringIO.new("abcdefg"))
entry.check_closed
p entry.getc,entry.pos,entry.bytes_read,entry.readpartial(2)
entry.pos = 1
p entry.read(2)
entry.seek(-2,IO::SEEK_END)
p entry.read,entry.eof?
entry.rewind
p entry.read
entry.close
p entry.closed?
