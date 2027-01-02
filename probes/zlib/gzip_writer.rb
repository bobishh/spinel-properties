# targets: Zlib::GzipWriter#<< Zlib::GzipWriter#comment= Zlib::GzipWriter#flush Zlib::GzipWriter#mtime= Zlib::GzipWriter#orig_name= Zlib::GzipWriter#pos Zlib::GzipWriter#print Zlib::GzipWriter#printf Zlib::GzipWriter#putc Zlib::GzipWriter#puts Zlib::GzipWriter#tell Zlib::GzipWriter#write Zlib::GzipWriter.open
require "zlib"
Zlib::GzipWriter.open("data.gz") do |g|
  g.mtime = 0
  g.orig_name = "input"
  g.comment = "memo"
  g << "a"
  g.print("b")
  g.printf("%02d", 3)
  g.putc(65)
  g.puts("end")
  g.flush
  p [:pos, g.pos, g.tell, g.write("")]
end
p [:bytes, Zlib.gunzip(File.binread("data.gz"))]
