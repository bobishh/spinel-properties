# targets: Psych::Coder#[] Psych::Coder#[]= Psych::Coder#add Psych::Coder#implicit Psych::Coder#implicit= Psych::Coder#map Psych::Coder#map= Psych::Coder#object Psych::Coder#object= Psych::Coder#represent_map Psych::Coder#represent_object Psych::Coder#represent_scalar Psych::Coder#represent_seq Psych::Coder#scalar Psych::Coder#scalar= Psych::Coder#seq Psych::Coder#seq= Psych::Coder#style Psych::Coder#style= Psych::Coder#tag Psych::Coder#tag= Psych::Coder#type
require "psych"
c = Psych::Coder.new("!packet")
p [:initial, c.type, c.tag, c.style, c.implicit, c["missing"]]
c.tag = "!record"
c.style = Psych::Nodes::Mapping::FLOW
c.implicit = true
c["a"] = 1
c.add("b", 2)
p [:map, c.type, c.tag, c.style, c.implicit, c.map, c["a"]]
c.represent_scalar("!value", "v")
p [:scalar, c.type, c.tag, c.scalar]
c.scalar = ""
p [:empty_scalar, c.scalar]
c.represent_seq("!items", [1, 2])
p [:sequence, c.type, c.tag, c.seq]
c.seq = []
p [:empty_sequence, c.seq]
c.represent_map("!map", {"name" => "three"})
p [:replacement, c.type, c.tag, c.map]
c.map = {}
p [:empty_map, c.map]
c.represent_object("!obj", 23)
p [:object, c.type, c.tag, c.object]
c.object = nil
p [:clear, c.object]
