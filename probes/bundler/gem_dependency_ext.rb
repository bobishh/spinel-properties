# targets: Gem::Dependency#force_ruby_platform Gem::Dependency#groups Gem::Dependency#groups= Gem::Dependency#source Gem::Dependency#source= Gem::Dependency#to_lock
require "bundler"
d = Gem::Dependency.new("demo", ">= 1.2", "< 2")
p [:defaults, d.groups, d.source, d.force_ruby_platform, d.to_lock]
d.groups = [:ci, :test]
d.source = :synthetic
p [:changed, d.groups, d.source, Gem::Dependency.new("other").to_lock]
