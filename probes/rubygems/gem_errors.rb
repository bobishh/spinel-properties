# targets: Gem::FilePermissionError#directory Gem::FormatException#file_path Gem::FormatException#file_path= Gem::GemNotInHomeException#spec Gem::GemNotInHomeException#spec= Gem::UninstallError#spec Gem::UninstallError#spec= Gem::SystemExitException#exit_code Gem::RuntimeRequirementNotMetError#message Gem::RuntimeRequirementNotMetError#suggestion Gem::RuntimeRequirementNotMetError#suggestion= Gem::SpecificGemNotFoundException#errors Gem::SpecificGemNotFoundException#name Gem::SpecificGemNotFoundException#version Gem::LoadError#name Gem::LoadError#name= Gem::LoadError#requirement Gem::LoadError#requirement= Gem::ConflictError#conflicts Gem::ConflictError#target
require "rubygems"
s = Gem::Specification.new("demo","2")
[Gem::GemNotInHomeException, Gem::UninstallError].each do |k|
  e = k.new
  e.spec = s
  p [k, e.spec == s]
end
e = Gem::FormatException.new
e.file_path = "dummy"
p [:path, e.file_path, Gem::FilePermissionError.new("fixture").directory, Gem::SystemExitException.new(2).exit_code]
r = Gem::RuntimeRequirementNotMetError.new("version")
p [:before, r.suggestion, r.message]
r.suggestion = "choose newer"
p [:after, r.suggestion, r.message]
n = Gem::SpecificGemNotFoundException.new("ghost","3",[:failure])
p [:missing, n.name, n.version, n.errors]
l = Gem::LoadError.new
l.name = "demo"
l.requirement = Gem::Requirement.new(">= 3")
p [:load, l.name, l.requirement.to_s]
c = Gem::ConflictError.new(s, {s => [Gem::Dependency.new("demo","< 2")]})
p [:conflicts, c.target.full_name, c.conflicts.values.flatten.map(&:to_s)]
