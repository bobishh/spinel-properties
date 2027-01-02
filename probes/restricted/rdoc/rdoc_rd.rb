# targets: RDoc::RD.parse RDoc::RD::BlockParser#_reduce_1 RDoc::RD::BlockParser#_reduce_10 RDoc::RD::BlockParser#_reduce_11 RDoc::RD::BlockParser#_reduce_12 RDoc::RD::BlockParser#_reduce_13 RDoc::RD::BlockParser#_reduce_14 RDoc::RD::BlockParser#_reduce_15 RDoc::RD::BlockParser#_reduce_16 RDoc::RD::BlockParser#_reduce_17 RDoc::RD::BlockParser#_reduce_18 RDoc::RD::BlockParser#_reduce_19 RDoc::RD::BlockParser#_reduce_2 RDoc::RD::BlockParser#_reduce_20 RDoc::RD::BlockParser#_reduce_21 RDoc::RD::BlockParser#_reduce_22 RDoc::RD::BlockParser#_reduce_27 RDoc::RD::BlockParser#_reduce_28 RDoc::RD::BlockParser#_reduce_29 RDoc::RD::BlockParser#_reduce_3 RDoc::RD::BlockParser#_reduce_30 RDoc::RD::BlockParser#_reduce_31 RDoc::RD::BlockParser#_reduce_32 RDoc::RD::BlockParser#_reduce_33 RDoc::RD::BlockParser#_reduce_34 RDoc::RD::BlockParser#_reduce_35 RDoc::RD::BlockParser#_reduce_36 RDoc::RD::BlockParser#_reduce_37 RDoc::RD::BlockParser#_reduce_38 RDoc::RD::BlockParser#_reduce_39 RDoc::RD::BlockParser#_reduce_4 RDoc::RD::BlockParser#_reduce_40 RDoc::RD::BlockParser#_reduce_41 RDoc::RD::BlockParser#_reduce_42 RDoc::RD::BlockParser#_reduce_43 RDoc::RD::BlockParser#_reduce_44 RDoc::RD::BlockParser#_reduce_45 RDoc::RD::BlockParser#_reduce_46 RDoc::RD::BlockParser#_reduce_47 RDoc::RD::BlockParser#_reduce_48 RDoc::RD::BlockParser#_reduce_49 RDoc::RD::BlockParser#_reduce_5 RDoc::RD::BlockParser#_reduce_50 RDoc::RD::BlockParser#_reduce_51 RDoc::RD::BlockParser#_reduce_52 RDoc::RD::BlockParser#_reduce_54 RDoc::RD::BlockParser#_reduce_55 RDoc::RD::BlockParser#_reduce_57 RDoc::RD::BlockParser#_reduce_6 RDoc::RD::BlockParser#_reduce_62 RDoc::RD::BlockParser#_reduce_63 RDoc::RD::BlockParser#_reduce_64 RDoc::RD::BlockParser#_reduce_65 RDoc::RD::BlockParser#_reduce_66 RDoc::RD::BlockParser#_reduce_67 RDoc::RD::BlockParser#_reduce_68 RDoc::RD::BlockParser#_reduce_69 RDoc::RD::BlockParser#_reduce_71 RDoc::RD::BlockParser#_reduce_72 RDoc::RD::BlockParser#_reduce_8 RDoc::RD::BlockParser#_reduce_9 RDoc::RD::BlockParser#_reduce_none RDoc::RD::BlockParser#add_footnote RDoc::RD::BlockParser#add_label RDoc::RD::BlockParser#content RDoc::RD::BlockParser#footnotes RDoc::RD::BlockParser#include_path RDoc::RD::BlockParser#include_path= RDoc::RD::BlockParser#labels RDoc::RD::BlockParser#line_index RDoc::RD::BlockParser#next_token RDoc::RD::BlockParser#on_error RDoc::RD::BlockParser#paragraph RDoc::RD::BlockParser#parse RDoc::RD::Inline#== RDoc::RD::Inline#append RDoc::RD::Inline#inspect RDoc::RD::Inline#rdoc RDoc::RD::Inline#reference RDoc::RD::Inline#to_s RDoc::RD::Inline.new RDoc::RD::InlineParser#_reduce_101 RDoc::RD::InlineParser#_reduce_102 RDoc::RD::InlineParser#_reduce_109 RDoc::RD::InlineParser#_reduce_111 RDoc::RD::InlineParser#_reduce_113 RDoc::RD::InlineParser#_reduce_114 RDoc::RD::InlineParser#_reduce_115 RDoc::RD::InlineParser#_reduce_13 RDoc::RD::InlineParser#_reduce_136 RDoc::RD::InlineParser#_reduce_14 RDoc::RD::InlineParser#_reduce_15 RDoc::RD::InlineParser#_reduce_16 RDoc::RD::InlineParser#_reduce_17 RDoc::RD::InlineParser#_reduce_18 RDoc::RD::InlineParser#_reduce_19 RDoc::RD::InlineParser#_reduce_2 RDoc::RD::InlineParser#_reduce_20 RDoc::RD::InlineParser#_reduce_21 RDoc::RD::InlineParser#_reduce_22 RDoc::RD::InlineParser#_reduce_23 RDoc::RD::InlineParser#_reduce_24 RDoc::RD::InlineParser#_reduce_25 RDoc::RD::InlineParser#_reduce_26 RDoc::RD::InlineParser#_reduce_27 RDoc::RD::InlineParser#_reduce_29 RDoc::RD::InlineParser#_reduce_3 RDoc::RD::InlineParser#_reduce_30 RDoc::RD::InlineParser#_reduce_31 RDoc::RD::InlineParser#_reduce_32 RDoc::RD::InlineParser#_reduce_33 RDoc::RD::InlineParser#_reduce_34 RDoc::RD::InlineParser#_reduce_36 RDoc::RD::InlineParser#_reduce_37 RDoc::RD::InlineParser#_reduce_38 RDoc::RD::InlineParser#_reduce_39 RDoc::RD::InlineParser#_reduce_40 RDoc::RD::InlineParser#_reduce_41 RDoc::RD::InlineParser#_reduce_43 RDoc::RD::InlineParser#_reduce_44 RDoc::RD::InlineParser#_reduce_45 RDoc::RD::InlineParser#_reduce_46 RDoc::RD::InlineParser#_reduce_57 RDoc::RD::InlineParser#_reduce_58 RDoc::RD::InlineParser#_reduce_59 RDoc::RD::InlineParser#_reduce_60 RDoc::RD::InlineParser#_reduce_62 RDoc::RD::InlineParser#_reduce_64 RDoc::RD::InlineParser#_reduce_78 RDoc::RD::InlineParser#_reduce_none RDoc::RD::InlineParser#inline RDoc::RD::InlineParser#next_token RDoc::RD::InlineParser#next_words_on_error RDoc::RD::InlineParser#on_error RDoc::RD::InlineParser#parse RDoc::RD::InlineParser#prev_words_on_error
require "rubygems"
require "rdoc"
require "rdoc/rd"
require "rdoc/rd/block_parser"
require "rdoc/rd/inline_parser"
rd = RDoc::RD
m = RDoc::Markup
source = "=begin\n= Sample\n\nSome ((*words*)).\n\n* first\n* second\n\n  code\n=end\n"
b = rd::BlockParser.new
b.include_path = ["."]
p [rd.parse(source).parts.map{ |part| part.class.name },b.parse(source.lines).parts.size,b.include_path,b.line_index]
p [b.add_label("title"),b.add_footnote("note"),b.labels,b.footnotes.size]
fragment = Struct.new(:content)
p b.content([fragment.new("first"),fragment.new(" second")]) # outcome: double
class InvalidBlock < RDoc::RD::BlockParser
  def next_token
    token = super # outcome: callback
    on_error(token.first,token.last,[]) # outcome: parse_error
  end
end
begin
  InvalidBlock.new.parse(source.lines)
rescue Racc::ParseError => e
  p e.message.lines[1]
end
inline = rd::InlineParser.new(b)
p [inline.parse("A ((*word*))"),inline.next_token,inline.prev_words_on_error("word"),inline.next_words_on_error]
begin
  inline.on_error(:EM_CLOSE,"*)",[]) # outcome: parse_error
rescue Racc::ParseError => e
  p e.message.lines.first
end
term = rd::Inline.new("Name")
p [term.append("s").to_s,term.reference,term.rdoc,term.inspect,term == inline.inline("Names")]
para = b.paragraph(["example"])
item = m::ListItem.new(nil,para)
doc = m::Document.new(para)
heading = m::Heading.new(1,"Topic")
# Feed completed symbol stacks to generated reductions, just as Racc does.
def reduce(parser, number, *values)
  result = parser.public_send("_reduce_#{number}",values,[],values.first)
  p [number,result.class.name,result.respond_to?(:parts) ? result.parts.size : result.to_s.gsub(/0x[0-9a-f]+/,"address")[0,48]]
  result
end
begin
  b._reduce_2([],[],nil) # outcome: parse_error
rescue Racc::ParseError => e
  p e.message
end
reduce(b,1,[para])
reduce(b,3,[heading],[para])
reduce(b,4,[para])
[5,6,8,9,54,55].each { |id| reduce(b,id,para) }
reduce(b,10,"\n")
reduce(b,11,doc)
reduce(b,12,[1,"First"])
reduce(b,13,"note.rd")
reduce(b,14,["one","two"])
reduce(b,15,["one"],"two ")
reduce(b,16,"first ")
reduce(b,17,:indent,["  code"])
reduce(b,18,["   line"])
reduce(b,19,["a"],"b")
reduce(b,20,["a"],"\n",["b"])
reduce(b,21,["line"],"\n")
reduce(b,22,"code")
reduce(b,27,[para])
[28,68].each { |id| reduce(b,id,:indent,[para]) }
reduce(b,29,:indent,[para],m::BlankLine.new)
reduce(b,30,[para],heading)
reduce(b,31,para)
[32,36,40,44].each { |id| p reduce(b,id,[item]).type }
[33,37,41,45].each { |id| reduce(b,id,[item],item) }
[34,38,42,46].each { |id| reduce(b,id,item) }
[35,39].each { |id| reduce(b,id,para,[para]) }
[43,47].each { |id| reduce(b,id,"label",[para]) }
reduce(b,48,:indent,para,[para])
reduce(b,49,:indent,para)
reduce(b,50,:indent,"\n",[para])
[51,57,71,72].each { |id| reduce(b,id) }
[52,67].each { |id| reduce(b,id,[para],[para]) }
[62,64,66].each { |id| reduce(b,id,"first",["second"]) }
[63,65,69].each { |id| reduce(b,id,"first") }
reduce(b,:none,para)
[2,38,39,43,45].each { |id| reduce(inline,id,inline.inline("one")," two") }
[3,22,23,26,27,40,46,57,:none].each { |id| reduce(inline,id,term) }
[13,14,15,16,17,101,102].each { |id| reduce(inline,id,:open,term,:close) }
reduce(inline,18,:open,term,["rdoc-label:","note"])
reduce(inline,19,:open,["rdoc-label:",term])
[20,24,29,30,32,34,36,37,113,114,115].each { |id| reduce(inline,id,:open,"name",:close) }
[21,25].each { |id| reduce(inline,id,term,inline.inline("topic")) }
[31,33,41,44,58,59,111].each { |id| reduce(inline,id,"value") }
[60,62,64,78,109,136].each { |id| reduce(inline,id,+"a","b") }
