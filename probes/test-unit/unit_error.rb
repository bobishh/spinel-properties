# targets: Test::Unit::Error#backtrace Test::Unit::Error#critical? Test::Unit::Error#exception Test::Unit::Error#label Test::Unit::Error#location Test::Unit::Error#long_display Test::Unit::Error#message Test::Unit::Error#method_name Test::Unit::Error#short_display Test::Unit::Error#single_character_display Test::Unit::Error#test_name Test::Unit::Error#to_s
require "test/unit/error"
a = ArgumentError.new("line one\nline two")
a.set_backtrace(["fixture.rb:4","synthetic.rb:9"])
e = Test::Unit::Error.new("sample", a, method_name: :sample)
p [:fields, e.test_name, e.method_name, e.exception.equal?(a), e.label, e.message, e.critical?]
p [:display, e.single_character_display, e.short_display, e.long_display, e.to_s == e.long_display]
p [:trace, e.backtrace, e.location]
