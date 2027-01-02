# targets: Gem::SourceFetchProblem#error Gem::SourceFetchProblem#exception Gem::SourceFetchProblem#source Gem::SourceFetchProblem#wordy
require "rubygems"
require "rubygems/uri"
s = Gem::Source.new("https://example.invalid/")
cause = RuntimeError.new("offline")
e = Gem::SourceFetchProblem.new(s,cause)
p [:issue, e.source.equal?(s), e.exception.equal?(e.error), e.error.message, e.wordy]
