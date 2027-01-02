# targets: Reline::LineEditor::DialogProcScope::CompletionJourneyData#list Reline::LineEditor::DialogProcScope::CompletionJourneyData#list= Reline::LineEditor::DialogProcScope::CompletionJourneyData#pointer Reline::LineEditor::DialogProcScope::CompletionJourneyData#pointer= Reline::LineEditor::DialogProcScope::CompletionJourneyData#postposing Reline::LineEditor::DialogProcScope::CompletionJourneyData#postposing= Reline::LineEditor::DialogProcScope::CompletionJourneyData#preposing Reline::LineEditor::DialogProcScope::CompletionJourneyData#preposing= Reline::LineEditor::DialogProcScope::CompletionJourneyData.[] Reline::LineEditor::DialogProcScope::CompletionJourneyData.inspect Reline::LineEditor::DialogProcScope::CompletionJourneyData.keyword_init? Reline::LineEditor::DialogProcScope::CompletionJourneyData.members Reline::LineEditor::DialogProcScope::CompletionJourneyData.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::LineEditor::DialogProcScope::CompletionJourneyData
p [:type, k.inspect, k.members, k.keyword_init?]
x = k.new
y = k["x", "y", ["abc"], 0]
p [:empty, x.to_a]
x.preposing = "x"
x.postposing = "y"
x.list = ["abc"]
x.pointer = 0
p [:assigned, x.preposing, x.postposing, x.list, x.pointer, x == y]
