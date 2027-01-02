# targets: ReplTypeCompletor::TypeAnalyzer::DigTarget#dig? ReplTypeCompletor::TypeAnalyzer::DigTarget#resolve ReplTypeCompletor::TypeAnalyzer::DigTarget#target?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "repl_type_completor"
a = ReplTypeCompletor::TypeAnalyzer
program = Prism.parse("5 + 1").value
node = program.statements.body.first
target = a::DigTarget.new([program], node) { |type, scope| p [type, scope] }
p [target.dig?(program), target.dig?(node), target.target?(program), target.target?(node)]
target.resolve(:value, :local)
