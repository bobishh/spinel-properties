# targets: Psych::Nodes::Document#implicit Psych::Nodes::Document#implicit= Psych::Nodes::Document#implicit_end Psych::Nodes::Document#implicit_end= Psych::Nodes::Document#root Psych::Nodes::Document#tag_directives Psych::Nodes::Document#tag_directives= Psych::Nodes::Document#version Psych::Nodes::Document#version= Psych::Nodes::Stream#encoding Psych::Nodes::Stream#encoding=
require "psych"
stream = Psych::Nodes::Stream.new
d = Psych::Nodes::Document.new
p [:initial, stream.encoding, d.root, d.version, d.tag_directives, d.implicit, d.implicit_end]
stream.encoding = Psych::Nodes::Stream::UTF8
d.version = [1, 1]
d.tag_directives = [["!doc!", "tag:example.org,2021:"]]
d.implicit = false
d.implicit_end = false
d.children << Psych::Nodes::Scalar.new("value")
stream.children << d
p [:document, stream.encoding, d.root.value, d.version, d.tag_directives, d.implicit, d.implicit_end]
p [:render, stream.yaml]
