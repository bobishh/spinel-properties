# targets: Reline::Core#add_dialog_proc Reline::Core#ambiguous_width Reline::Core#auto_indent_proc Reline::Core#auto_indent_proc= Reline::Core#autocompletion Reline::Core#autocompletion= Reline::Core#basic_quote_characters Reline::Core#basic_quote_characters= Reline::Core#basic_word_break_characters Reline::Core#basic_word_break_characters= Reline::Core#completer_quote_characters Reline::Core#completer_quote_characters= Reline::Core#completer_word_break_characters Reline::Core#completer_word_break_characters= Reline::Core#completion_append_character Reline::Core#completion_append_character= Reline::Core#completion_case_fold Reline::Core#completion_case_fold= Reline::Core#completion_proc Reline::Core#completion_proc= Reline::Core#completion_quote_character Reline::Core#config Reline::Core#config= Reline::Core#dialog_proc Reline::Core#dig_perfect_match_proc Reline::Core#dig_perfect_match_proc= Reline::Core#emacs_editing_mode Reline::Core#emacs_editing_mode? Reline::Core#encoding Reline::Core#filename_quote_characters Reline::Core#filename_quote_characters= Reline::Core#get_screen_size Reline::Core#input= Reline::Core#io_gate Reline::Core#key_stroke Reline::Core#key_stroke= Reline::Core#last_incremental_search Reline::Core#last_incremental_search= Reline::Core#line_editor Reline::Core#line_editor= Reline::Core#output Reline::Core#output= Reline::Core#output_modifier_proc Reline::Core#output_modifier_proc= Reline::Core#pre_input_hook Reline::Core#pre_input_hook= Reline::Core#prompt_proc Reline::Core#prompt_proc= Reline::Core#special_prefixes Reline::Core#special_prefixes= Reline::Core#vi_editing_mode Reline::Core#vi_editing_mode?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
x = Reline.core
require "stringio"
sink = StringIO.new
x.input = StringIO.new("")
x.output = sink
c = Reline::Config.new
x.config = c
x.line_editor = Reline::LineEditor.new(c)
x.key_stroke = Reline::KeyStroke.new(c, Encoding::UTF_8)
p [:state, x.io_gate.dumb?, x.output == sink, x.config == c, x.encoding.name, x.key_stroke.class, x.line_editor.class]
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
