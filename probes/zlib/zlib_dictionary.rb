# targets: Zlib::Deflate#<< Zlib::Deflate#deflate Zlib::Deflate#flush Zlib::Deflate#params Zlib::Deflate#set_dictionary Zlib::Deflate.deflate Zlib::Inflate#<< Zlib::Inflate#add_dictionary Zlib::Inflate#inflate Zlib::Inflate#set_dictionary Zlib::Inflate#sync Zlib::Inflate#sync_point? Zlib::Inflate.inflate
require "zlib"
source = "word word"
plain = Zlib::Deflate.deflate(source)
p [:round, Zlib::Inflate.inflate(plain)]
z = Zlib::Deflate.new
z.set_dictionary("word")
z << "word "
data = z.flush(Zlib::SYNC_FLUSH)
z.avail_out = 512
z.params(Zlib::BEST_SPEED, Zlib::DEFAULT_STRATEGY)
data << z.deflate("word", Zlib::FINISH)
z.close
d = Zlib::Inflate.new
d.add_dictionary("word")
p [:inflate, d.inflate(data)]
d.close
d = Zlib::Inflate.new
begin
  d << data
rescue Zlib::NeedDict => e
  d.set_dictionary("word")
  p [:resume, e.class, d.inflate("")]
end
d.close
d = Zlib::Inflate.new
p [:sync, d.sync_point?, d.sync("")]
d.close
