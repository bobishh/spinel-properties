# targets: Test::Unit::Pending#critical? Test::Unit::Pending#label Test::Unit::Pending#location Test::Unit::Pending#long_display Test::Unit::Pending#message Test::Unit::Pending#method_name Test::Unit::Pending#short_display Test::Unit::Pending#single_character_display Test::Unit::Pending#test_name Test::Unit::Pending#to_s
require "test/unit/pending"
e = Test::Unit::Pending.new("sample", ["fixture.rb:7"], "problem\nmore", method_name: :sample, expected: 3, actual: 4, source_location: ["fixture.rb",7], user_message: "note")
p [:fields, e.test_name, e.method_name, e.message, e.location, e.critical?]
p [:text, e.label, e.single_character_display, e.short_display, e.long_display, e.to_s]
