# targets: IRB::NestingParser.open_tokens IRB::NestingParser.parse_by_line IRB::NestingParser.scan_opens IRB::RubyLex#assignment_expression? IRB::RubyLex#calc_indent_level IRB::RubyLex#check_code_state IRB::RubyLex#check_code_syntax IRB::RubyLex#check_termination_in_prev_line IRB::RubyLex#code_terminated? IRB::RubyLex#free_indent_token? IRB::RubyLex#indent_difference IRB::RubyLex#ltype_from_open_tokens IRB::RubyLex#process_indent_level IRB::RubyLex#should_continue? IRB::RubyLex.compile_with_errors_suppressed IRB::RubyLex.generate_local_variables_assign_code IRB::RubyLex.interpolate_ripper_ignored_tokens IRB::RubyLex.ripper_lex_without_warning
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
k = IRB::RubyLex
lexer = k.new
p [:locals, k.generate_local_variables_assign_code([:foo, :bar])]
p [:compile, k.compile_with_errors_suppressed("x") { |src,n| [src,n] }]
["x = 1\n", "if x\n  y", "1 +\n", "x )"].each do |code|
  tokens = k.ripper_lex_without_warning(code)
  opens = IRB::NestingParser.open_tokens(tokens)
  seen = []
  IRB::NestingParser.scan_opens(tokens) { |t, stack| seen << [t.event, stack.length] }
  p [:tokens, seen, k.interpolate_ripper_ignored_tokens(code, tokens).size]
  p [:syntax, lexer.assignment_expression?(code, local_variables: []), lexer.check_code_syntax(code, local_variables: []), lexer.check_code_state(code, local_variables: []).last]
  p [:end, lexer.code_terminated?(code, tokens, opens, local_variables: []), lexer.should_continue?(tokens), lexer.check_termination_in_prev_line(code, local_variables: [])]
  lines = code.lines
  results = IRB::NestingParser.parse_by_line(tokens)
  p [:indent, lexer.calc_indent_level(opens), lexer.ltype_from_open_tokens(opens), lexer.free_indent_token?(tokens.first), lexer.indent_difference(lines, results, 0), lexer.process_indent_level(tokens, lines, 0, false)]
end
