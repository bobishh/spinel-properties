# targets: Reline::LineEditor::CompletionJourneyState#line_index Reline::LineEditor::CompletionJourneyState#line_index= Reline::LineEditor::CompletionJourneyState#list Reline::LineEditor::CompletionJourneyState#list= Reline::LineEditor::CompletionJourneyState#pointer Reline::LineEditor::CompletionJourneyState#pointer= Reline::LineEditor::CompletionJourneyState#post Reline::LineEditor::CompletionJourneyState#post= Reline::LineEditor::CompletionJourneyState#pre Reline::LineEditor::CompletionJourneyState#pre= Reline::LineEditor::CompletionJourneyState#target Reline::LineEditor::CompletionJourneyState#target= Reline::LineEditor::CompletionJourneyState.[] Reline::LineEditor::CompletionJourneyState.inspect Reline::LineEditor::CompletionJourneyState.keyword_init? Reline::LineEditor::CompletionJourneyState.members Reline::LineEditor::CompletionJourneyState.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::LineEditor::CompletionJourneyState
p [:type, k.inspect, k.members, k.keyword_init?]
x = k.new
y = k[1, "a", "b", "c", ["b"], 0]
p [:empty, x.to_a]
x.line_index = 1
x.pre = "a"
x.target = "b"
x.post = "c"
x.list = ["b"]
x.pointer = 0
p [:assigned, x.line_index, x.pre, x.target, x.post, x.list, x.pointer, x == y]
