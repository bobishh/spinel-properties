# targets: JSON::Ext::Generator::State#[] JSON::Ext::Generator::State#[]= JSON::Ext::Generator::State#array_nl JSON::Ext::Generator::State#array_nl= JSON::Ext::Generator::State#object_nl JSON::Ext::Generator::State#object_nl= JSON::Ext::Generator::State#indent JSON::Ext::Generator::State#indent= JSON::Ext::Generator::State#space JSON::Ext::Generator::State#space= JSON::Ext::Generator::State#space_before JSON::Ext::Generator::State#space_before= JSON::Ext::Generator::State#generate JSON::Ext::Generator::State#merge JSON::Ext::Generator::State#to_hash JSON::Ext::Generator::State#to_h JSON::Ext::Generator::State.from_state JSON::Ext::Generator::State.generate
require "json"
s = JSON::Ext::Generator::State.from_state({})
s.indent = "  "
s.space = " "
s.space_before = " "
s.array_nl = "\n"
s.object_nl = "\n"
p [:layout, s.indent, s.space, s.space_before, s.array_nl, s.object_nl]
data = {"x"=>[1,2]}
p [:pretty, s.generate(data), s.to_h == s.to_hash]
s[:space] = ""
p [:compact, s[:space], s.merge(indent: "").generate(data), JSON::Ext::Generator::State.generate(data, {}, nil)]
