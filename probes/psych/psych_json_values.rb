# targets: Psych::JSON::RubyEvents#visit_String Psych::JSON::RubyEvents#visit_Symbol Psych::JSON::RubyEvents#visit_Time Psych::JSON::RubyEvents#visit_DateTime Psych::Visitors::JSONTree#accept
require "psych"
require "date"
require "json"
emitter = Psych::JSON::TreeBuilder.new
scanner = Psych::ScalarScanner.new(Psych::ClassLoader.new)
visitor = Psych::Visitors::JSONTree.new(emitter,scanner,{})
visitor.start
emitter.start_document([],[],false)
emitter.start_sequence(nil,nil,true,Psych::Nodes::Sequence::FLOW)
visitor.visit_String("true")
visitor.visit_Symbol(:yes)
visitor.visit_Time(Time.utc(2020,2,29,3,4,5))
visitor.visit_DateTime(DateTime.new(2020,2,29,3,4,5,0))
visitor.accept(["line\nbreak",false,nil])
emitter.end_sequence
emitter.end_document(true)
root = visitor.tree
p [:nodes,root.children.first.root.children.map { |n| [n.class,n.style] }]
p [:json,JSON.parse(root.yaml(nil,line_width: -1))]
