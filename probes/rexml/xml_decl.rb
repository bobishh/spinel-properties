# targets: REXML::XMLDecl#== REXML::XMLDecl#clone REXML::XMLDecl#dowrite REXML::XMLDecl#inspect REXML::XMLDecl#node_type REXML::XMLDecl#nowrite REXML::XMLDecl#old_enc= REXML::XMLDecl#stand_alone? REXML::XMLDecl#standalone REXML::XMLDecl#standalone= REXML::XMLDecl#version REXML::XMLDecl#version= REXML::XMLDecl#write REXML::XMLDecl#writeencoding REXML::XMLDecl#writethis REXML::XMLDecl#xmldecl REXML::XMLDecl.default REXML::XMLDecl#encoding=
require "rexml/document"
x = REXML::XMLDecl.default
p [:default, x.version, x.standalone, x.stand_alone?, x.node_type, x.writethis, x.writeencoding]
x.xmldecl("1.0", "UTF-8", "no")
x.version = "1.1"
x.old_enc = "UTF-8"
x.encoding = "UTF-8"
x.standalone = "yes"
x.dowrite
out = +""
x.write(out)
p [:explicit, x == x.clone, x.inspect, out]
x.nowrite
p [:suppress, x.writethis]
