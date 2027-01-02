# targets: REXML::Encoding#decode REXML::Encoding#encode REXML::Encoding#encoding REXML::Encoding#encoding= REXML::Formatters::Default#write REXML::Formatters::Pretty#compact REXML::Formatters::Pretty#compact= REXML::Formatters::Pretty#width REXML::Formatters::Pretty#width= REXML::Output#<< REXML::Output#encoding REXML::Output#to_s
require "rexml/document"
require "rexml/formatters/pretty"
d = REXML::Document.new("<r><a>abc</a></r>")
text = +""
out = REXML::Output.new(text, "UTF-8")
out << ""
p [:output, out.encoding, out.to_s]
REXML::Formatters::Default.new.write(d, out)
p [:compact, text]
fmt = REXML::Formatters::Pretty.new(2)
fmt.width = 8
fmt.compact = true
pretty = +""
fmt.write(d, pretty)
p [:pretty, fmt.width, fmt.compact, pretty]
codec = Object.new.extend(REXML::Encoding)
codec.encoding = "ISO-8859-1"
p [:encoding, codec.encoding, codec.encode("é").bytes, codec.decode(codec.encode("é"))]
