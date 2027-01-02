# targets: Reline::Config#add_default_key_binding Reline::Config#add_default_key_binding_by_keymap Reline::Config#add_oneshot_key_binding Reline::Config#autocompletion Reline::Config#autocompletion= Reline::Config#bind_key Reline::Config#bind_variable Reline::Config#completion_ignore_case Reline::Config#completion_ignore_case= Reline::Config#convert_meta Reline::Config#convert_meta= Reline::Config#disable_completion Reline::Config#disable_completion= Reline::Config#editing_mode Reline::Config#editing_mode= Reline::Config#editing_mode_is? Reline::Config#emacs_mode_string Reline::Config#emacs_mode_string= Reline::Config#enable_bracketed_paste Reline::Config#enable_bracketed_paste= Reline::Config#handle_directive Reline::Config#history_size Reline::Config#history_size= Reline::Config#inputrc_path Reline::Config#isearch_terminators Reline::Config#isearch_terminators= Reline::Config#key_bindings Reline::Config#key_notation_to_code Reline::Config#keymap Reline::Config#keyseq_timeout Reline::Config#keyseq_timeout= Reline::Config#loaded? Reline::Config#parse_key_binding Reline::Config#parse_keyseq Reline::Config#read Reline::Config#read_lines Reline::Config#reload Reline::Config#reset Reline::Config#reset_oneshot_key_bindings Reline::Config#reset_variables Reline::Config#retrieve_string Reline::Config#show_all_if_ambiguous Reline::Config#show_all_if_ambiguous= Reline::Config#show_mode_in_prompt Reline::Config#show_mode_in_prompt= Reline::Config#test_mode Reline::Config#vi_cmd_mode_string Reline::Config#vi_cmd_mode_string= Reline::Config#vi_ins_mode_string Reline::Config#vi_ins_mode_string= Reline::Config::InvalidInputrc#file Reline::Config::InvalidInputrc#file= Reline::Config::InvalidInputrc#lineno Reline::Config::InvalidInputrc#lineno=
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
c = Reline::Config.new
p [:start, c.test_mode, c.loaded?, c.editing_mode.class, c.keymap.class]
c.autocompletion = true
p [:autocompletion, c.autocompletion]
c.completion_ignore_case = true
p [:completion_ignore_case, c.completion_ignore_case]
c.convert_meta = false
p [:convert_meta, c.convert_meta]
c.disable_completion = true
p [:disable_completion, c.disable_completion]
c.emacs_mode_string = "em"
p [:emacs_mode_string, c.emacs_mode_string]
c.enable_bracketed_paste = false
p [:enable_bracketed_paste, c.enable_bracketed_paste]
c.history_size = 3
p [:history_size, c.history_size]
c.isearch_terminators = "a"
p [:isearch_terminators, c.isearch_terminators]
c.keyseq_timeout = 1
p [:keyseq_timeout, c.keyseq_timeout]
c.show_all_if_ambiguous = true
p [:show_all_if_ambiguous, c.show_all_if_ambiguous]
c.show_mode_in_prompt = true
p [:show_mode_in_prompt, c.show_mode_in_prompt]
c.vi_cmd_mode_string = "cmd"
p [:vi_cmd_mode_string, c.vi_cmd_mode_string]
c.vi_ins_mode_string = "ins"
p [:vi_ins_mode_string, c.vi_ins_mode_string]
c.editing_mode = :vi_command
c.reset
p [:mode, c.editing_mode_is?(:vi_insert)]
c.reset_variables
c.add_default_key_binding([1,2], :first)
c.add_default_key_binding_by_keymap(:emacs, [1,3], :other)
c.add_oneshot_key_binding([1,2], :once)
p [:keys, c.key_bindings.get([1,2]), c.key_bindings.get([1,3])]
c.reset_oneshot_key_bindings
p [:after, c.key_bindings.get([1,2])]
c.bind_key('"x"', "forward-char")
p [:bound, c.key_bindings.get([120]), c.parse_key_binding('"z"', "backward-char")]
p [:escaped, c.key_notation_to_code('\\C-a'), c.parse_keyseq('a\\t'), c.retrieve_string('"b"')]
c.bind_variable("history-size", "6", "6")
p [:history, c.history_size]
stack = []
c.handle_directive("if Ruby", "inputrc", 1, stack)
p [:stack, stack]
File.write("inputrc", "set history-size 2\n")
c.read("inputrc")
p [:file, c.inputrc_path == File.expand_path("inputrc"), c.loaded?, c.history_size]
File.write("inputrc", "set history-size 4\n")
c.reload
p [:again, c.history_size]
begin
  c.read_lines(["$else"], "local")
rescue Reline::Config::InvalidInputrc => e
  e.file = "local"
  e.lineno = 1
  p [:invalid, e.class, e.file, e.lineno]
end
