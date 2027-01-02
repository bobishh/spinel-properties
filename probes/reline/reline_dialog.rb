# targets: Reline::LineEditor::Dialog#call Reline::LineEditor::Dialog#column Reline::LineEditor::Dialog#column= Reline::LineEditor::Dialog#contents Reline::LineEditor::Dialog#contents= Reline::LineEditor::Dialog#name Reline::LineEditor::Dialog#pointer Reline::LineEditor::Dialog#pointer= Reline::LineEditor::Dialog#scroll_top Reline::LineEditor::Dialog#scroll_top= Reline::LineEditor::Dialog#set_cursor_pos Reline::LineEditor::Dialog#trap_key Reline::LineEditor::Dialog#trap_key= Reline::LineEditor::Dialog#vertical_offset Reline::LineEditor::Dialog#vertical_offset= Reline::LineEditor::Dialog#width Reline::LineEditor::Dialog#width= Reline::LineEditor::DialogProcScope#call Reline::LineEditor::DialogProcScope#call_completion_proc_with_checking_args Reline::LineEditor::DialogProcScope#completion_journey_data Reline::LineEditor::DialogProcScope#config Reline::LineEditor::DialogProcScope#context Reline::LineEditor::DialogProcScope#cursor_pos Reline::LineEditor::DialogProcScope#dialog Reline::LineEditor::DialogProcScope#just_cursor_moving Reline::LineEditor::DialogProcScope#key Reline::LineEditor::DialogProcScope#preferred_dialog_height Reline::LineEditor::DialogProcScope#retrieve_completion_block Reline::LineEditor::DialogProcScope#screen_height Reline::LineEditor::DialogProcScope#screen_width Reline::LineEditor::DialogProcScope#set_cursor_pos Reline::LineEditor::DialogProcScope#set_dialog Reline::LineEditor::DialogProcScope#set_key Reline::LineEditor::MenuInfo#lines Reline::LineEditor::MenuInfo#list
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
c = Reline::Config.new
x = Reline::LineEditor.new(c)
x.reset
x.insert_text("ab")
x.completion_proc = proc { |text| [text, text + "c"] }
scope = Reline::LineEditor::DialogProcScope.new(x, c, proc { [key, context] }, :local)
d = Reline::LineEditor::Dialog.new(:local, c, scope)
d.set_cursor_pos(2,3)
d.contents = ["aa", "界a"]
p [:computed, d.name, d.contents, d.width]
d.width = 5
d.scroll_top = 1
d.pointer = 0
d.column = 2
d.vertical_offset = 3
d.trap_key = [27,65]
p [:dialog, d.width, d.scroll_top, d.pointer, d.column, d.vertical_offset, d.trap_key, d.call(:tab)]
scope.set_dialog(d)
scope.set_key(:next)
scope.set_cursor_pos(1, 1)
p [:scope, scope.call, scope.dialog.equal?(d), scope.config == c, scope.cursor_pos, scope.key, scope.context]
p [:screen, scope.screen_height, scope.screen_width, scope.preferred_dialog_height, scope.just_cursor_moving]
p [:complete, scope.retrieve_completion_block, scope.call_completion_proc_with_checking_args("", "a",""), scope.completion_journey_data]
menu = Reline::LineEditor::MenuInfo.new(["b","aa","c"])
p [:menu, menu.list, menu.lines(3), menu.lines(20)]
