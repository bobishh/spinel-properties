# targets: Test::Unit::Notification#critical? Test::Unit::Notification#label Test::Unit::Notification#location Test::Unit::Notification#long_display Test::Unit::Notification#message Test::Unit::Notification#method_name Test::Unit::Notification#short_display Test::Unit::Notification#single_character_display Test::Unit::Notification#test_name Test::Unit::Notification#to_s
require "test/unit/notification"
e = Test::Unit::Notification.new("sample", ["fixture.rb:7"], "problem\nmore", method_name: :sample, expected: 3, actual: 4, source_location: ["fixture.rb",7], user_message: "note")
p [:fields, e.test_name, e.method_name, e.message, e.location, e.critical?]
p [:text, e.label, e.single_character_display, e.short_display, e.long_display, e.to_s]
