# targets: Reline::LineEditor#add_dialog_proc Reline::LineEditor#auto_indent_proc Reline::LineEditor#auto_indent_proc= Reline::LineEditor#byte_pointer Reline::LineEditor#byte_pointer= Reline::LineEditor#calculate_overlay_levels Reline::LineEditor#call_completion_proc Reline::LineEditor#call_completion_proc_with_checking_args Reline::LineEditor#clear_dialogs Reline::LineEditor#completion_append_character Reline::LineEditor#completion_append_character= Reline::LineEditor#completion_proc Reline::LineEditor#completion_proc= Reline::LineEditor#confirm_multiline_termination Reline::LineEditor#confirm_multiline_termination_proc Reline::LineEditor#confirm_multiline_termination_proc= Reline::LineEditor#current_byte_pointer_cursor Reline::LineEditor#current_line Reline::LineEditor#delete_text Reline::LineEditor#dialog_proc_scope_completion_journey_data Reline::LineEditor#dig_perfect_match_proc Reline::LineEditor#dig_perfect_match_proc= Reline::LineEditor#editing_mode Reline::LineEditor#encoding Reline::LineEditor#eof? Reline::LineEditor#finish Reline::LineEditor#finished? Reline::LineEditor#input_key Reline::LineEditor#insert_multiline_text Reline::LineEditor#insert_text Reline::LineEditor#io_gate Reline::LineEditor#line Reline::LineEditor#modified_lines Reline::LineEditor#multiline_off Reline::LineEditor#multiline_on Reline::LineEditor#output_modifier_proc Reline::LineEditor#output_modifier_proc= Reline::LineEditor#prompt_list Reline::LineEditor#prompt_proc Reline::LineEditor#prompt_proc= Reline::LineEditor#push_undo_redo Reline::LineEditor#render Reline::LineEditor#render_finished Reline::LineEditor#render_line_differential Reline::LineEditor#rerender Reline::LineEditor#reset Reline::LineEditor#reset_line Reline::LineEditor#reset_variables Reline::LineEditor#rest_height Reline::LineEditor#retrieve_completion_block Reline::LineEditor#screen_height Reline::LineEditor#screen_scroll_top Reline::LineEditor#screen_width Reline::LineEditor#scroll_into_view Reline::LineEditor#set_current_line Reline::LineEditor#set_pasting_state Reline::LineEditor#update Reline::LineEditor#update_dialogs Reline::LineEditor#upper_space_height Reline::LineEditor#whole_buffer Reline::LineEditor#whole_lines Reline::LineEditor#with_cache Reline::LineEditor#wrap_method_call Reline::LineEditor#wrapped_cursor_position Reline::LineEditor#wrapped_prompt_and_input_lines
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
require "stringio"
out = StringIO.new
Reline.output = out
Reline.input = StringIO.new("")
e = Reline::LineEditor.new(Reline::Config.new)
e.reset_variables
e.reset("> ")
p [:initial, e.io_gate.dumb?, e.encoding.name, e.editing_mode.class, e.eof?, e.finished?]
e.insert_text("a界")
e.byte_pointer = 1
p [:position, e.line, e.current_line, e.current_byte_pointer_cursor, e.byte_pointer]
e.delete_text(0,1)
e.set_current_line("abc", 2)
e.multiline_on
e.insert_multiline_text("x\ny")
p [:lines, e.whole_buffer, e.whole_lines, e.modified_lines, e.prompt_list]
e.confirm_multiline_termination_proc = proc { |s| s.end_with?("\n") }
p [:confirm, e.confirm_multiline_termination_proc.class, e.confirm_multiline_termination]
p [:completion, e.retrieve_completion_block, e.dialog_proc_scope_completion_journey_data]
e.completion_proc = proc { |s| [s] }
e.completion_append_character = "."
e.dig_perfect_match_proc = proc { |s| s }
p [:match, e.call_completion_proc("", "a", "", nil), e.call_completion_proc_with_checking_args("", nil, ""), e.completion_proc.class, e.completion_append_character, e.dig_perfect_match_proc.class]
e.multiline_off
e.reset_line
e.set_pasting_state(true)
e.input_key(Reline::Key.new("a", :ed_insert))
e.set_pasting_state(false)
e.update(Reline::Key.new("b", :ed_insert))
e.push_undo_redo(false)
e.wrap_method_call(:ed_move_to_beg, "a", false)
p [:edit, e.current_line, e.byte_pointer]
e.auto_indent_proc = proc { 0 }
e.output_modifier_proc = proc { |s, **opts| s }
e.prompt_proc = proc { |lines| lines.map { "> " } }
p [:callbacks, e.auto_indent_proc.class, e.output_modifier_proc.class, e.prompt_proc.class]
e.add_dialog_proc(:test, proc { nil })
e.update_dialogs
e.clear_dialogs
e.scroll_into_view
p [:size, e.screen_height, e.screen_width, e.screen_scroll_top, e.rest_height(0), e.upper_space_height(0)]
p [:layout, e.wrapped_cursor_position, e.wrapped_prompt_and_input_lines, e.calculate_overlay_levels([[0, 3, 1], [1, 1, 2]])]
p [:cache, e.with_cache(:local, 2) { |n| n + 1 }, e.with_cache(:local, 2) { 0 }]
e.render_line_differential([], [[0, 1, "x"]])
e.render
e.rerender
e.finish
e.render_finished
p [:done, e.finished?, out.string]
