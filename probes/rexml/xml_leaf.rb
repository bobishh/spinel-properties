# targets: REXML::CData#clone REXML::CData#to_s REXML::CData#value REXML::CData#write REXML::Comment#<=> REXML::Comment#== REXML::Comment#clone REXML::Comment#node_type REXML::Comment#string REXML::Comment#string= REXML::Comment#to_s REXML::Comment#write REXML::Instruction#== REXML::Instruction#clone REXML::Instruction#content REXML::Instruction#content= REXML::Instruction#inspect REXML::Instruction#node_type REXML::Instruction#target REXML::Instruction#target= REXML::Instruction#write
require "rexml/document"
c = REXML::Comment.new("note")
old = c.clone
c.string = "other"
p [:comment, c.string, c.node_type, c == old, c <=> old, c.to_s]
i = REXML::Instruction.new("tag", +"a")
copy = i.clone
i.content = "b"
i.target = "other"
p [:instruction, i.target, i.content, i.inspect, i.node_type, i == copy]
data = REXML::CData.new("<x>")
out = +""
c.write(out)
i.write(out)
data.write(out)
p [:out, data.to_s, data.clone.value, out]
