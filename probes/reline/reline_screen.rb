# targets: Reline::LineEditor::RenderedScreen#base_y Reline::LineEditor::RenderedScreen#base_y= Reline::LineEditor::RenderedScreen#cursor_y Reline::LineEditor::RenderedScreen#cursor_y= Reline::LineEditor::RenderedScreen#lines Reline::LineEditor::RenderedScreen#lines= Reline::LineEditor::RenderedScreen.[] Reline::LineEditor::RenderedScreen.inspect Reline::LineEditor::RenderedScreen.keyword_init? Reline::LineEditor::RenderedScreen.members Reline::LineEditor::RenderedScreen.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::LineEditor::RenderedScreen
p [:type, k.inspect, k.members, k.keyword_init?]
x = k.new
y = k[base_y: 2, lines: ["a"], cursor_y: 3]
p [:empty, x.to_a]
x.base_y = 2
x.lines = ["a"]
x.cursor_y = 3
p [:assigned, x.base_y, x.lines, x.cursor_y, x == y]
