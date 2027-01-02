# targets: Test::Unit::Failure#actual Test::Unit::Failure#critical? Test::Unit::Failure#diff Test::Unit::Failure#expected Test::Unit::Failure#inspected_actual Test::Unit::Failure#inspected_expected Test::Unit::Failure#label Test::Unit::Failure#location Test::Unit::Failure#long_display Test::Unit::Failure#message Test::Unit::Failure#method_name Test::Unit::Failure#short_display Test::Unit::Failure#single_character_display Test::Unit::Failure#source_location Test::Unit::Failure#test_name Test::Unit::Failure#to_s Test::Unit::Failure#user_message
require "test/unit/assertions"
require "test/unit/failure"
e = Test::Unit::Failure.new("sample", ["fixture.rb:7"], "problem\nmore", method_name: :sample, expected: 3, actual: 4, source_location: ["fixture.rb",7], user_message: "note")
p [:fields, e.test_name, e.method_name, e.message, e.location, e.critical?]
p [:text, e.label, e.single_character_display, e.short_display, e.long_display, e.to_s]
p [:failure, e.expected, e.actual, e.inspected_expected, e.inspected_actual, e.diff, e.source_location, e.user_message]
