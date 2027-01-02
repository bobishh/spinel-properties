# targets: REXML::Declaration#to_s REXML::Declaration#write REXML::NotationDecl#name REXML::NotationDecl#public REXML::NotationDecl#public= REXML::NotationDecl#system REXML::NotationDecl#system= REXML::NotationDecl#to_s REXML::NotationDecl#write REXML::ReferenceWriter#write
require "rexml/document"
n = REXML::NotationDecl.new("abc", "PUBLIC", "note", "local")
p [:name, n.name, n.public, n.system]
n.public = "updated"
n.system = "item"
out = +""
n.write(out)
p [:notation, n.to_s, out]
ref = +""
REXML::ReferenceWriter.new("PUBLIC", "id", "item").write(ref)
d = REXML::Declaration.new("ELEMENT r EMPTY")
out = +""
d.write(out, 0)
p [:decl, d.to_s, out, ref]
