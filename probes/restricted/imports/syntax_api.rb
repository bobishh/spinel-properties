# targets: SyntaxSuggest.call SyntaxSuggest.handle_error SyntaxSuggest.invalid? SyntaxSuggest.record_dir SyntaxSuggest.use_prism_parser? SyntaxSuggest.valid? SyntaxSuggest.valid_without? SyntaxSuggest::AroundBlockScan#code_block SyntaxSuggest::AroundBlockScan#force_add_empty SyntaxSuggest::AroundBlockScan#force_add_hidden SyntaxSuggest::AroundBlockScan#inspect SyntaxSuggest::AroundBlockScan#lines SyntaxSuggest::AroundBlockScan#lookahead_balance_one_line SyntaxSuggest::AroundBlockScan#scan_adjacent_indent SyntaxSuggest::AroundBlockScan#scan_neighbors_not_empty SyntaxSuggest::AroundBlockScan#scan_while SyntaxSuggest::AroundBlockScan#stop_after_kw SyntaxSuggest::BlockExpand#call SyntaxSuggest::BlockExpand#expand_indent SyntaxSuggest::BlockExpand#expand_neighbors SyntaxSuggest::BlockExpand#inspect SyntaxSuggest::Capture::BeforeAfterKeywordEnds#call SyntaxSuggest::Capture::FallingIndentLines#call SyntaxSuggest::CaptureCodeContext#call SyntaxSuggest::CaptureCodeContext#capture_before_after_kws SyntaxSuggest::CaptureCodeContext#capture_falling_indent SyntaxSuggest::CaptureCodeContext#capture_first_kw_end_same_indent SyntaxSuggest::CaptureCodeContext#capture_last_end_same_indent SyntaxSuggest::CaptureCodeContext#code_lines SyntaxSuggest::CaptureCodeContext#sorted_lines SyntaxSuggest::CleanDocument#call SyntaxSuggest::CleanDocument#clean_sweep SyntaxSuggest::CleanDocument#join_consecutive! SyntaxSuggest::CleanDocument#join_groups SyntaxSuggest::CleanDocument#join_heredoc! SyntaxSuggest::CleanDocument#join_trailing_slash! SyntaxSuggest::CleanDocument#lines SyntaxSuggest::CleanDocument#take_while_including SyntaxSuggest::CleanDocument#to_s SyntaxSuggest::Cli#call SyntaxSuggest::Cli#options SyntaxSuggest::Cli#options= SyntaxSuggest::Cli#parse SyntaxSuggest::Cli#parser SyntaxSuggest::CodeBlock#<=> SyntaxSuggest::CodeBlock#current_indent SyntaxSuggest::CodeBlock#delete SyntaxSuggest::CodeBlock#deleted? SyntaxSuggest::CodeBlock#ends_at SyntaxSuggest::CodeBlock#hidden? SyntaxSuggest::CodeBlock#invalid? SyntaxSuggest::CodeBlock#is_end? SyntaxSuggest::CodeBlock#lines SyntaxSuggest::CodeBlock#mark_invisible SyntaxSuggest::CodeBlock#starts_at SyntaxSuggest::CodeBlock#to_s SyntaxSuggest::CodeBlock#valid? SyntaxSuggest::CodeBlock#visible_lines SyntaxSuggest::CodeFrontier#<< SyntaxSuggest::CodeFrontier#count SyntaxSuggest::CodeFrontier#detect_invalid_blocks SyntaxSuggest::CodeFrontier#expand? SyntaxSuggest::CodeFrontier#holds_all_syntax_errors? SyntaxSuggest::CodeFrontier#next_indent_line SyntaxSuggest::CodeFrontier#pop SyntaxSuggest::CodeFrontier#register_engulf_block SyntaxSuggest::CodeFrontier#register_indent_block SyntaxSuggest::CodeFrontier.combination SyntaxSuggest::CodeLine#<=> SyntaxSuggest::CodeLine#empty? SyntaxSuggest::CodeLine#hidden? SyntaxSuggest::CodeLine#ignore_newline_not_beg? SyntaxSuggest::CodeLine#indent SyntaxSuggest::CodeLine#indent_index SyntaxSuggest::CodeLine#index SyntaxSuggest::CodeLine#is_end? SyntaxSuggest::CodeLine#is_kw? SyntaxSuggest::CodeLine#lex SyntaxSuggest::CodeLine#line SyntaxSuggest::CodeLine#line_number SyntaxSuggest::CodeLine#mark_invisible SyntaxSuggest::CodeLine#not_empty? SyntaxSuggest::CodeLine#number SyntaxSuggest::CodeLine#original SyntaxSuggest::CodeLine#to_s SyntaxSuggest::CodeLine#trailing_slash? SyntaxSuggest::CodeLine#visible? SyntaxSuggest::CodeLine.from_source SyntaxSuggest::CodeSearch#call SyntaxSuggest::CodeSearch#code_lines SyntaxSuggest::CodeSearch#create_blocks_from_untracked_lines SyntaxSuggest::CodeSearch#expand_existing SyntaxSuggest::CodeSearch#invalid_blocks SyntaxSuggest::CodeSearch#push SyntaxSuggest::CodeSearch#record SyntaxSuggest::CodeSearch#record_dir SyntaxSuggest::DisplayCodeWithLineNumbers#call SyntaxSuggest::DisplayInvalidBlocks#call SyntaxSuggest::DisplayInvalidBlocks#document_ok? SyntaxSuggest::DisplayInvalidBlocks#filename SyntaxSuggest::ExplainSyntax#call SyntaxSuggest::ExplainSyntax#errors SyntaxSuggest::ExplainSyntax#missing SyntaxSuggest::ExplainSyntax#why SyntaxSuggest::GetParseErrors.errors SyntaxSuggest::LeftRightLexCount#count_end SyntaxSuggest::LeftRightLexCount#count_for_char SyntaxSuggest::LeftRightLexCount#count_kw SyntaxSuggest::LeftRightLexCount#count_lex SyntaxSuggest::LeftRightLexCount#missing SyntaxSuggest::LexAll#[] SyntaxSuggest::LexAll#each SyntaxSuggest::LexAll#last SyntaxSuggest::LexAll#to_a SyntaxSuggest::LexAll.lex SyntaxSuggest::LexValue#expr_beg? SyntaxSuggest::LexValue#expr_label? SyntaxSuggest::LexValue#fname? SyntaxSuggest::LexValue#ignore_newline? SyntaxSuggest::LexValue#is_end? SyntaxSuggest::LexValue#is_kw? SyntaxSuggest::LexValue#line SyntaxSuggest::LexValue#state SyntaxSuggest::LexValue#token SyntaxSuggest::LexValue#type SyntaxSuggest::MiniStringIO#isatty SyntaxSuggest::MiniStringIO#puts SyntaxSuggest::MiniStringIO#string SyntaxSuggest::ParseBlocksFromIndentLine#code_lines SyntaxSuggest::ParseBlocksFromIndentLine#each_neighbor_block SyntaxSuggest::PathnameFromMessage#call SyntaxSuggest::PathnameFromMessage#name SyntaxSuggest::PathnameFromMessage#skip_missing_file_name? SyntaxSuggest::PathnameFromMessage#stop? SyntaxSuggest::PriorityEngulfQueue#empty? SyntaxSuggest::PriorityEngulfQueue#length SyntaxSuggest::PriorityEngulfQueue#peek SyntaxSuggest::PriorityEngulfQueue#pop SyntaxSuggest::PriorityEngulfQueue#push SyntaxSuggest::PriorityEngulfQueue#to_a SyntaxSuggest::PriorityQueue#<< SyntaxSuggest::PriorityQueue#elements SyntaxSuggest::PriorityQueue#empty? SyntaxSuggest::PriorityQueue#exchange SyntaxSuggest::PriorityQueue#length SyntaxSuggest::PriorityQueue#peek SyntaxSuggest::PriorityQueue#pop SyntaxSuggest::PriorityQueue#sorted SyntaxSuggest::PriorityQueue#to_a SyntaxSuggest::ScanHistory#after_index SyntaxSuggest::ScanHistory#before_index SyntaxSuggest::ScanHistory#changed? SyntaxSuggest::ScanHistory#commit_if_changed SyntaxSuggest::ScanHistory#lines SyntaxSuggest::ScanHistory#next_down SyntaxSuggest::ScanHistory#next_up SyntaxSuggest::ScanHistory#revert_last_commit SyntaxSuggest::ScanHistory#scan SyntaxSuggest::ScanHistory#stash_changes SyntaxSuggest::UnvisitedLines#empty? SyntaxSuggest::UnvisitedLines#peek SyntaxSuggest::UnvisitedLines#pop SyntaxSuggest::UnvisitedLines#visit_block
require "rubygems"
require "syntax_suggest/api"
s = SyntaxSuggest
bad = "def sample\n  def nested\nend\n"
good = "def sample\n  value\nend\n"
p [s.use_prism_parser?, s.valid?(good), s.invalid?(bad)]
lines = s::CodeLine.from_source(bad)
p s.valid_without?(without_lines: lines[1], code_lines: lines)
lex = s::LexAll.new(source: bad)
p [s::LexAll.lex(good, 1).length, lex[0].token, lex.last.token, lex.to_a.length]
counts = s::LeftRightLexCount.new
counts.count_kw
counts.count_end
lex.each do |item|
  counts.count_lex(item)
  p [item.type, item.token, item.line, item.state.to_i, item.fname?, item.is_end?, item.is_kw?,
     item.expr_beg?, item.expr_label?, item.ignore_newline?]
end
p [counts.count_for_char("("), counts.missing]
lines.each do |line|
  p [line.line_number, line.number, line.index, line.original, line.line, line.indent, line.indent_index,
     line.lex.size, line.to_s, line.is_kw?, line.is_end?, line.empty?, line.not_empty?, line.trailing_slash?,
     line.ignore_newline_not_beg?, line.visible?, line.hidden?, line <=> lines.first]
end
explain = s::ExplainSyntax.new(code_lines: lines)
explain.call
p [explain.missing, explain.why("end"), explain.errors, s::GetParseErrors.errors(bad)]
block = s::CodeBlock.new(lines: [lines[1]])
other = s::CodeBlock.new(lines: [lines[0]])
p [block.starts_at, block.ends_at, block.current_indent, block.visible_lines.length, block.is_end?, block.hidden?,
   block.invalid?, block.valid?, block.to_s, block.lines.length, block <=> other]
p s::DisplayCodeWithLineNumbers.new(lines: lines).call
buf = s::MiniStringIO.new(isatty: false)
buf.puts("Example")
display = s::DisplayInvalidBlocks.new(code_lines: lines, blocks: [block], io: buf, filename: "example.rb")
display.call
p [display.document_ok?, display.filename, buf.isatty, buf.string]
search = s::CodeSearch.new(bad, record_dir: nil)
search.call
p [search.invalid_blocks.map(&:to_s), search.code_lines.length, search.record_dir]
File.write("bad.rb", bad)
path = s::PathnameFromMessage.new("bad.rb:2: syntax error")
p [path.skip_missing_file_name?, path.stop?, path.call.name.to_s]
io = StringIO.new
s.call(source: good, io: io, terminal: false, record_dir: nil)
s.handle_error(SyntaxError.new("bad.rb:2: syntax error"), io: io, re_raise: false)
p io.string
doc = s::CleanDocument.new(source: good)
doc.call
p [doc.lines.length, doc.to_s, doc.clean_sweep(source: good)]
doc.join_heredoc!
doc.join_consecutive!
doc.join_trailing_slash!
doc.join_groups([])
p doc.take_while_including { |line| line.is_kw? }.size
queue = s::PriorityQueue.new
p queue.empty?
[3, 1, 7].each { |value| queue << value }
queue.exchange(1, 2)
p [queue.elements.dup, queue.to_a.dup, queue.length, queue.peek, queue.sorted, queue.pop]
pending = s::PriorityEngulfQueue.new
pending.push(block)
p [pending.to_a.length, pending.empty?, pending.peek.to_s, pending.length, pending.pop.to_s]
unseen = s::UnvisitedLines.new(code_lines: lines)
unseen.visit_block(block)
p [unseen.empty?, unseen.peek.number, unseen.pop.number]
frontier = s::CodeFrontier.new(code_lines: lines)
frontier.register_indent_block(block)
frontier.register_engulf_block(block)
frontier << block
p [frontier.count, frontier.expand?, frontier.next_indent_line.number, frontier.holds_all_syntax_errors?,
   frontier.detect_invalid_blocks.length, frontier.pop.to_s, s::CodeFrontier.combination([1, 2])]
history = s::ScanHistory.new(code_lines: lines, block: block)
p [history.next_up.number, history.next_down.number]
history.scan(up: ->(line, kw, ends) { true }, down: ->(line, kw, ends) { true })
p [history.changed?, history.before_index, history.after_index, history.lines.length]
history.commit_if_changed
history.revert_last_commit
history.stash_changes
p history.lines.length
scanner = s::AroundBlockScan.new(code_lines: lines, block: block)
scanner.force_add_empty
scanner.force_add_hidden
scanner.stop_after_kw
scanner.scan_while { |line| line.not_empty? }
scanner.lookahead_balance_one_line
scanner.scan_neighbors_not_empty
scanner.scan_adjacent_indent
p [scanner.code_block.to_s, scanner.lines.length, scanner.inspect.class]
expand = s::BlockExpand.new(code_lines: lines)
p [expand.call(block).to_s, expand.expand_indent(block).to_s, expand.expand_neighbors(block).to_s, expand.inspect.class]
ctx = s::CaptureCodeContext.new(blocks: [block], code_lines: lines)
ctx.capture_first_kw_end_same_indent(block)
ctx.capture_last_end_same_indent(block)
ctx.capture_before_after_kws(block)
ctx.capture_falling_indent(block)
ctx.call
p [ctx.code_lines.size, ctx.sorted_lines.size]
s::Capture::BeforeAfterKeywordEnds.new(code_lines: lines, block: block).call { |line| p line.number }
s::Capture::FallingIndentLines.new(code_lines: lines, block: block).call { |line| p line.number }
blocks = s::ParseBlocksFromIndentLine.new(code_lines: lines)
p blocks.code_lines.length
blocks.each_neighbor_block(lines[1]) { |neighbor| p neighbor.to_s }
block.mark_invisible
block.delete
lines.first.mark_invisible
p [block.hidden?, block.deleted?, lines.first.visible?]
