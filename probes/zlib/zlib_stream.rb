# targets: Zlib::ZStream#adler Zlib::ZStream#avail_in Zlib::ZStream#avail_out Zlib::ZStream#avail_out= Zlib::ZStream#close Zlib::ZStream#closed? Zlib::ZStream#data_type Zlib::ZStream#end Zlib::ZStream#ended? Zlib::ZStream#finish Zlib::ZStream#finished? Zlib::ZStream#flush_next_in Zlib::ZStream#flush_next_out Zlib::ZStream#reset Zlib::ZStream#stream_end? Zlib::ZStream#total_in Zlib::ZStream#total_out
require "zlib"
z = Zlib::Deflate.new
z.avail_out = 512
p [:start, z.avail_in, z.avail_out >= 0, z.finished?, z.closed?, z.ended?]
z << "abc"
p [:bytes, z.total_in, z.total_out >= 0, z.adler, z.data_type, z.flush_next_in.bytesize]
head = z.flush_next_out
tail = z.finish
p [:end, z.stream_end?, z.finished?, Zlib.inflate(head + tail)]
z.reset
p [:reset, z.total_in, z.total_out, z.finished?]
z.close
p [:closed, z.closed?]
other = Zlib::Deflate.new
other.end
p [:ended, other.ended?]
