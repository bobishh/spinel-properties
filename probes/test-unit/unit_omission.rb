# targets: Test::Unit::Omission#critical? Test::Unit::Omission#label Test::Unit::Omission#location Test::Unit::Omission#long_display Test::Unit::Omission#message Test::Unit::Omission#method_name Test::Unit::Omission#short_display Test::Unit::Omission#single_character_display Test::Unit::Omission#test_name Test::Unit::Omission#to_s
require "test/unit/omission"
e = Test::Unit::Omission.new("sample", ["fixture.rb:7"], "problem\nmore", method_name: :sample, expected: 3, actual: 4, source_location: ["fixture.rb",7], user_message: "note")
p [:fields, e.test_name, e.method_name, e.message, e.location, e.critical?]
p [:text, e.label, e.single_character_display, e.short_display, e.long_display, e.to_s]
