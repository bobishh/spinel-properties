# targets: RDoc::Markdown#_Digit RDoc::Markdown#_EmptyTitle RDoc::Markdown#_RefTitleParens RDoc::Markdown#apply_with_args RDoc::Markdown#current_character RDoc::Markdown#current_column RDoc::Markdown#current_line RDoc::Markdown#current_pos_info RDoc::Markdown#external_invoke RDoc::Markdown#failed_rule RDoc::Markdown#failing_rule_offset RDoc::Markdown#failure_caret RDoc::Markdown#failure_character RDoc::Markdown#failure_info RDoc::Markdown#failure_oneline RDoc::Markdown#get_line RDoc::Markdown#grow_lr RDoc::Markdown#lines RDoc::Markdown#note RDoc::Markdown#position_line_offsets RDoc::Markdown#raise_error RDoc::Markdown#show_error RDoc::Markdown#show_pos RDoc::Markdown.extension RDoc::Markdown.rule_info RDoc::Markdown::KpegPosInfo#char RDoc::Markdown::KpegPosInfo#char= RDoc::Markdown::KpegPosInfo#col RDoc::Markdown::KpegPosInfo#col= RDoc::Markdown::KpegPosInfo#line RDoc::Markdown::KpegPosInfo#line= RDoc::Markdown::KpegPosInfo#lno RDoc::Markdown::KpegPosInfo#lno= RDoc::Markdown::KpegPosInfo#pos RDoc::Markdown::KpegPosInfo#pos= RDoc::Markdown::KpegPosInfo.[] RDoc::Markdown::KpegPosInfo.inspect RDoc::Markdown::KpegPosInfo.keyword_init? RDoc::Markdown::KpegPosInfo.members RDoc::Markdown::KpegPosInfo.new RDoc::Markdown::Literals#_NonAlphanumeric RDoc::Markdown::Literals#apply RDoc::Markdown::Literals#apply_with_args RDoc::Markdown::Literals#current_character RDoc::Markdown::Literals#current_column RDoc::Markdown::Literals#current_line RDoc::Markdown::Literals#current_pos_info RDoc::Markdown::Literals#failed_rule RDoc::Markdown::Literals#failing_rule_offset RDoc::Markdown::Literals#failure_caret RDoc::Markdown::Literals#failure_character RDoc::Markdown::Literals#failure_info RDoc::Markdown::Literals#failure_oneline RDoc::Markdown::Literals#get_byte RDoc::Markdown::Literals#get_line RDoc::Markdown::Literals#get_text RDoc::Markdown::Literals#grow_lr RDoc::Markdown::Literals#lines RDoc::Markdown::Literals#parse RDoc::Markdown::Literals#pos= RDoc::Markdown::Literals#position_line_offsets RDoc::Markdown::Literals#raise_error RDoc::Markdown::Literals#result RDoc::Markdown::Literals#result= RDoc::Markdown::Literals#show_error RDoc::Markdown::Literals#show_pos RDoc::Markdown::Literals#string RDoc::Markdown::Literals.rule_info RDoc::Markdown::Literals::KpegPosInfo#char RDoc::Markdown::Literals::KpegPosInfo#char= RDoc::Markdown::Literals::KpegPosInfo#col RDoc::Markdown::Literals::KpegPosInfo#col= RDoc::Markdown::Literals::KpegPosInfo#line RDoc::Markdown::Literals::KpegPosInfo#line= RDoc::Markdown::Literals::KpegPosInfo#lno RDoc::Markdown::Literals::KpegPosInfo#lno= RDoc::Markdown::Literals::KpegPosInfo#pos RDoc::Markdown::Literals::KpegPosInfo#pos= RDoc::Markdown::Literals::KpegPosInfo.[] RDoc::Markdown::Literals::KpegPosInfo.inspect RDoc::Markdown::Literals::KpegPosInfo.keyword_init? RDoc::Markdown::Literals::KpegPosInfo.members RDoc::Markdown::Literals::KpegPosInfo.new RDoc::Markdown::Literals::MemoEntry#ans RDoc::Markdown::Literals::MemoEntry#left_rec RDoc::Markdown::Literals::MemoEntry#left_rec= RDoc::Markdown::Literals::MemoEntry#move! RDoc::Markdown::Literals::MemoEntry#pos RDoc::Markdown::Literals::MemoEntry#result RDoc::Markdown::Literals::MemoEntry#set RDoc::Markdown::Literals::RuleInfo#name RDoc::Markdown::Literals::RuleInfo#rendered RDoc::Markdown::MemoEntry#left_rec= RDoc::Markdown::RuleInfo#name RDoc::Markdown::RuleInfo#rendered
require "rubygems"
require "rdoc"
require "rdoc/markdown"
require "stringio"
RDoc::Markdown.extension(:local_test)
md = RDoc::Markdown.new(RDoc::Markdown::DEFAULT_EXTENSIONS.dup)
md.setup_parser("7")
p md._Digit
p md._EmptyTitle
md.setup_parser("(caption)\n")
p md._RefTitleParens
md.setup_parser("9")
p md.external_invoke(RDoc::Markdown::Literals.new("1"), :_Digit)
begin
  md.note("x")
rescue NameError => error
  p [error.class, error.name]
end
lit = RDoc::Markdown::Literals.new(".")
p lit._NonAlphanumeric
lit.setup_parser("a")
p lit.parse("Alphanumeric")
lit.pos = 0
p [lit.string, lit.get_byte, lit.get_text(0)]
lit.result = :value
p lit.result
lit.pos = 0
p lit.apply(:_Alphanumeric)
[md, lit].each do |parser|
  parser.setup_parser("7x\nnext\n")
  rule = parser.equal?(md) ? :_Digit : :_Alphanumeric
  p parser.apply_with_args(rule)
  parser.set_failed_rule(rule)
  p [parser.current_line, parser.current_column, parser.current_character, parser.lines.to_a, parser.position_line_offsets, parser.get_line(0)]
  p [parser.show_pos, parser.failed_rule, parser.failing_rule_offset, parser.failure_info, parser.failure_caret, parser.failure_character, parser.failure_oneline]
  output = StringIO.new
  parser.show_error(output)
  p output.string
  begin
    parser.raise_error
  rescue RDoc::Markdown::ParseError, RDoc::Markdown::Literals::ParseError => error
    p error.class
  end
  position = parser.current_pos_info
  position.pos = 0
  position.line = "7x\n"
  position.char = "7"
  position.lno = 1
  position.col = 1
  p [position.pos, position.line, position.char, position.lno, position.col]
  info = parser.class::KpegPosInfo
  p [info.members, info.inspect, info.keyword_init?, info[0, 1, 1, "7x", "7"] == info.new(0, 1, 1, "7x", "7")]
  meta = parser.class.rule_info("digit", "[0-9]")
  p [meta.name, meta.rendered]
  memo = parser.class::MemoEntry.new(nil, 0)
  memo.left_rec = true
  p [memo.left_rec, memo.set]
  memo.move!(true, 1, "7")
  p [memo.pos, memo.ans, memo.result, memo.set, memo.left_rec]
  p parser.grow_lr(rule, nil, 0, memo)
end
