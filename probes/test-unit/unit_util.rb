# targets: Test::Unit::Util::Output#capture_output Test::Unit::Util::BacktraceFilter.filter_backtrace Test::Unit::Util::MethodOwnerFinder.find
require "test/unit/testcase"
u = Test::Unit::Util
p [:filter, u::BacktraceFilter.filter_backtrace(["fixture.rb:3", "example.rb:7"])]
p [:owner, u::MethodOwnerFinder.find([], :size)]
p [:captured, Object.new.extend(u::Output).capture_output { print "ok"; warn "bad" }]
