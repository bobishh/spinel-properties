# targets: Gem::PlatformMismatch#add_platform Gem::PlatformMismatch#name Gem::PlatformMismatch#platforms Gem::PlatformMismatch#version Gem::PlatformMismatch#wordy
require "rubygems"
m = Gem::PlatformMismatch.new("sample",Gem::Version.new("1.0"))
p [:initial, m.name,m.version.to_s,m.platforms]
m.add_platform("arm-linux")
m.add_platform("arm-linux")
p [:mismatch, m.platforms, m.wordy]
