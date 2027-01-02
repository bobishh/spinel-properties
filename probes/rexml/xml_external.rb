# targets: REXML::ExternalEntity#to_s REXML::ExternalEntity#write
require "rexml/document"
x = REXML::ExternalEntity.new("literal")
out = +""
x.write(out, 0)
p [:text, x.to_s, out]
