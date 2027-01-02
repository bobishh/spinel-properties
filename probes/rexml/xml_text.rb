# targets: REXML::Text#<< REXML::Text#<=> REXML::Text#clone REXML::Text#doctype REXML::Text#empty? REXML::Text#indent_text REXML::Text#inspect REXML::Text#node_type REXML::Text#parent= REXML::Text#raw REXML::Text#raw= REXML::Text#to_s REXML::Text#value REXML::Text#value= REXML::Text#wrap REXML::Text#write REXML::Text#write_with_substitution REXML::Text#xpath REXML::Text.check REXML::Text.expand REXML::Text.normalize REXML::Text.read_with_substitution REXML::Text.unnormalize
require "rexml/document"
r = REXML::Element.new("r")
t = REXML::Text.new("a")
t.parent = r
t << " b"
p [:text, t.node_type, t.xpath, t.empty?, t.doctype, t.raw, t.inspect, t.to_s, t.value]
p [:compare, t <=> t.clone, t <=> REXML::Text.new("b")]
t.raw = false
t.value = "a < b"
out = +""
t.write(out)
t.write_with_substitution(out, +"a&b")
p [:write, out, t.indent_text("a\nb", 1), t.wrap("one two three", 6)]
p [:escape, REXML::Text.normalize("a&b"), REXML::Text.unnormalize("a&amp;b"), REXML::Text.read_with_substitution(+"a&lt;b")]
p [:expand, REXML::Text.expand("amp", nil, nil), REXML::Text.check("ok", /</)]
