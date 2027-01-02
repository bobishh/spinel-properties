# targets: RDoc::Markdown#setup_parser RDoc::Markdown#set_string RDoc::Markdown#setup_foreign_grammar RDoc::Markdown::Literals#setup_parser RDoc::Markdown::Literals#set_string RDoc::Markdown::Literals#setup_foreign_grammar RDoc::Markdown#peg_parse RDoc::Markdown#apply RDoc::Markdown#pos RDoc::Markdown#scan RDoc::Markdown#match_string RDoc::Markdown#pos= RDoc::Markdown#set_failed_rule RDoc::Markdown::MemoEntry#left_rec RDoc::Markdown::MemoEntry#move! RDoc::Markdown::Literals#external_invoke RDoc::Markdown#string RDoc::Markdown::Literals#scan RDoc::Markdown::Literals#set_failed_rule RDoc::Markdown#result= RDoc::Markdown#get_text RDoc::Markdown::MemoEntry#pos RDoc::Markdown::MemoEntry#set RDoc::Markdown::MemoEntry#result RDoc::Markdown::MemoEntry#ans RDoc::Markdown#get_byte RDoc::Markdown::Literals#match_string RDoc::Markdown::Literals#pos RDoc::Markdown#inner_parse RDoc::Markdown#result RDoc::Markup::ToJoinedParagraph#start_accepting RDoc::Markup::Formatter#accept_document RDoc::Markup::ToJoinedParagraph#accept_paragraph RDoc::Markup::ToJoinedParagraph#end_accepting RDoc::Markup::ToJoinedParagraph#accept_heading RDoc::Markup::ToJoinedParagraph#accept_block_quote RDoc::Markup::ToJoinedParagraph#accept_rule RDoc::Markup::ToJoinedParagraph#accept_verbatim RDoc::Markup::ToJoinedParagraph#accept_list_start RDoc::Markup::ToJoinedParagraph#accept_list_item_start RDoc::Markup::ToJoinedParagraph#accept_list_item_end RDoc::Markup::ToJoinedParagraph#accept_list_end RDoc::Markdown#note_for RDoc::Markdown#parse_table_cells RDoc::Markdown#parse_cell_inline RDoc::Markup::ToJoinedParagraph#accept_table RDoc::Markup::ToJoinedParagraph#accept_raw
require "rubygems"
require "rdoc"
require "rdoc/markdown"
parser = RDoc::Markdown.new(RDoc::Markdown::DEFAULT_EXTENSIONS.dup)
document = parser.parse("# A\n\nText\n")
literal = RDoc::Markdown::Literals.new("")
[parser, literal].each do |item|
  item.setup_parser("a b\n")
  item.setup_foreign_grammar
  item.set_string("a b\n", 0)
  p [item.match_string("a"), item.scan(/\G /), item.pos]
  item.set_failed_rule(:_Newline)
end
parser.pos = 0
p [parser.string, parser.get_byte, parser.get_text(0)]
parser.result = "x"
p parser.result
parser.pos = 0
p literal.external_invoke(parser, :_Alphanumeric)
parser.setup_parser("entry\n\n")
p [parser.peg_parse, parser.result.class]
parser.setup_parser("a")
p parser.apply(:_Alphanumeric)
p parser.inner_parse("Example\n\n").map { |part| part.class }
p parser.note_for("a")
memo = RDoc::Markdown::MemoEntry.new(nil, 0)
memo.move!(true, 1, "a")
p [memo.left_rec, memo.pos, memo.set, memo.result, memo.ans]
mark = RDoc::Markup
table = mark::Table.new(["*Name*"], [:left], [["A"]])
p parser.parse_table_cells(table).header
p parser.parse_cell_inline("**bold**")
visitor = mark::ToJoinedParagraph.new
visitor.start_accepting
visitor.accept_document(document)
para = mark::Paragraph.new("one", " two ")
visitor.accept_paragraph(para)
visitor.accept_heading(mark::Heading.new(1, "A"))
visitor.accept_block_quote(mark::BlockQuote.new(para))
visitor.accept_rule(mark::Rule.new(1))
visitor.accept_verbatim(mark::Verbatim.new("sample"))
item = mark::ListItem.new(nil, para)
list = mark::List.new(:BULLET, item)
visitor.accept_list_start(list)
visitor.accept_list_item_start(item)
visitor.accept_list_item_end(item)
visitor.accept_list_end(list)
visitor.accept_table(table.header, table.body, table.align)
visitor.accept_raw(mark::Raw.new("<em>item</em>"))
visitor.end_accepting
p para.parts
