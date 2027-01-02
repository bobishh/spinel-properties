# targets: ARGF.getc ARGF.getbyte ARGF.readchar ARGF.readbyte ARGF.readpartial ARGF.read_nonblock ARGF.read ARGF.readline ARGF.readlines ARGF.to_a ARGF.set_encoding ARGF.external_encoding ARGF.internal_encoding ARGF.binmode ARGF.binmode?
File.write("text", "βabc123456\nend\n")
ARGV.replace(["text", "text", "text"])
ARGF.set_encoding("UTF-8")
p [:encoding, ARGF.external_encoding.name, ARGF.internal_encoding, ARGF.binmode?]
p [:chars, ARGF.getc, ARGF.getbyte, ARGF.readchar, ARGF.readbyte]
p [:bytes, ARGF.readpartial(2), ARGF.read_nonblock(2), ARGF.read(2)]
p [:line, ARGF.readline, ARGF.readline]
ARGF.binmode
p [:binary, ARGF.binmode?, ARGF.readlines.map(&:bytes)]
ARGV << "text"
p [:again, ARGF.to_a.map(&:bytes)]
begin
  ARGF.readbyte
rescue EOFError => e
  p [:end, e.class]
end
