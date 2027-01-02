# targets: REXML::Entity#external REXML::Entity#name REXML::Entity#ndata REXML::Entity#normalized REXML::Entity#pubid REXML::Entity#ref REXML::Entity#to_s REXML::Entity#unnormalized REXML::Entity#value REXML::Entity#write REXML::Entity.matches?
require "rexml/document"
x = REXML::Entity.new("item", "local")
p [:entity, x.name, x.value, x.ref, x.external, x.pubid, x.ndata]
p [:forms, x.to_s, x.normalized, x.unnormalized]
out = +""
x.write(out)
p [:out, out, !!REXML::Entity.matches?(out), !!REXML::Entity.matches?("plain")]
