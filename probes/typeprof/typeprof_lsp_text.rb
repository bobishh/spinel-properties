# targets: TypeProf::LSP::Text.split TypeProf::LSP::Text#path TypeProf::LSP::Text#version TypeProf::LSP::Text#lines TypeProf::LSP::Text#apply_changes TypeProf::LSP::Text#string TypeProf::LSP::Text#validate TypeProf::LSP::Text#modify_for_completion
require "typeprof"
require "typeprof/lsp/text"
text = TypeProf::LSP::Text
p [:lines, text.split(""),text.split("a\n"),text.split("a\r\nb")]
doc = text.new("demo.rb","one\ntwo\n",1)
p [:document,doc.path,doc.version,doc.lines]
doc.apply_changes([{range: {start: {line: 0, character: 1}, end: {line: 1,character: 1}},text: "!\nnew\n"}],2)
p [:edited,doc.string,doc.version,doc.validate]
["x.","A::","x..",""].each do |src|
  doc = text.new("demo.rb",src,1)
  doc.modify_for_completion([],{line: 0, character: src.length}) { |updated, trigger, pos| p [:preview, updated,trigger,pos] }
  p [:original,doc.string]
end
