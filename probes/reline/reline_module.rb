# targets: Reline.add_dialog_proc Reline.ambiguous_width Reline.auto_indent_proc Reline.auto_indent_proc= Reline.autocompletion Reline.autocompletion= Reline.basic_quote_characters Reline.basic_quote_characters= Reline.basic_word_break_characters Reline.basic_word_break_characters= Reline.completer_quote_characters Reline.completer_quote_characters= Reline.completer_word_break_characters Reline.completer_word_break_characters= Reline.completion_append_character Reline.completion_append_character= Reline.completion_case_fold Reline.completion_case_fold= Reline.completion_proc Reline.completion_proc= Reline.completion_quote_character Reline.core Reline.delete_text Reline.dialog_proc Reline.dig_perfect_match_proc Reline.dig_perfect_match_proc= Reline.emacs_editing_mode Reline.emacs_editing_mode? Reline.encoding_system_needs Reline.filename_quote_characters Reline.filename_quote_characters= Reline.get_screen_size Reline.input= Reline.insert_text Reline.last_incremental_search Reline.last_incremental_search= Reline.line_buffer Reline.line_editor Reline.output= Reline.output_modifier_proc Reline.output_modifier_proc= Reline.point Reline.point= Reline.pre_input_hook Reline.pre_input_hook= Reline.prompt_proc Reline.prompt_proc= Reline.redisplay Reline.special_prefixes Reline.special_prefixes= Reline.ungetc Reline.vi_editing_mode Reline.vi_editing_mode?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
x = Reline
require "stringio"
sink = StringIO.new
x.input = StringIO.new("")
x.output = sink
p [:init, x.core.class, x.line_editor.class, x.encoding_system_needs.name, x.eof?]
x.line_editor.reset
x.insert_text("abcd")
x.point = 2
x.delete_text(1, 1)
p [:buffer, x.point, x.line_buffer]
x.redisplay
x.ungetc(97)
p [:redisplay, sink.string, x.core.io_gate.getc(0)]
x.autocompletion = true
p [:autocompletion, x.autocompletion]
x.basic_quote_characters = "a"
p [:basic_quote_characters, x.basic_quote_characters]
x.basic_word_break_characters = " "
p [:basic_word_break_characters, x.basic_word_break_characters]
x.completer_quote_characters = "x"
p [:completer_quote_characters, x.completer_quote_characters]
x.completer_word_break_characters = "/"
p [:completer_word_break_characters, x.completer_word_break_characters]
x.completion_append_character = "xy"
p [:completion_append_character, x.completion_append_character]
x.completion_case_fold = true
p [:completion_case_fold, x.completion_case_fold]
x.filename_quote_characters = "z"
p [:filename_quote_characters, x.filename_quote_characters]
x.last_incremental_search = "word"
p [:last_incremental_search, x.last_incremental_search]
x.special_prefixes = "@"
p [:special_prefixes, x.special_prefixes]
callback = proc { |v| v }
x.completion_proc = callback
p [:completion_proc, x.completion_proc.equal?(callback)]
x.output_modifier_proc = callback
p [:output_modifier_proc, x.output_modifier_proc.equal?(callback)]
x.prompt_proc = callback
p [:prompt_proc, x.prompt_proc.equal?(callback)]
x.auto_indent_proc = callback
p [:auto_indent_proc, x.auto_indent_proc.equal?(callback)]
x.pre_input_hook = callback
p [:pre_input_hook, x.pre_input_hook.equal?(callback)]
x.dig_perfect_match_proc = callback
p [:dig_perfect_match_proc, x.dig_perfect_match_proc.equal?(callback)]
x.add_dialog_proc(:test, callback, [:ctx])
p [:dialog, x.dialog_proc(:test).context]
x.add_dialog_proc(:test, nil)
p [:removed, x.dialog_proc(:test), x.completion_quote_character]
x.vi_editing_mode
p [:vi, x.vi_editing_mode?, x.emacs_editing_mode?]
x.emacs_editing_mode
p [:emacs, x.vi_editing_mode?, x.emacs_editing_mode?, x.get_screen_size, x.ambiguous_width]
begin
  x.completion_proc = 1
rescue ArgumentError => e
  p [:invalid, e.class]
end
