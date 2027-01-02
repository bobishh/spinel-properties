# targets: Minitest::Assertions#diff Minitest::Assertions#things_to_diff Minitest::Assertions#message Minitest::Assertions#exception_details Minitest::Assertions#mu_pp Minitest::Assertions#mu_pp_for_diff Minitest::Assertions#_where Minitest::Assertions#skipped? Minitest::Assertions.diff Minitest::Assertions.diff=
require "minitest"
Minitest::Assertions.diff = nil
t = Minitest::Test.new("sample")
p [:display, Minitest::Assertions.diff, t.diff(1, 2), t.things_to_diff("a", "b"), t.mu_pp([nil,false]), t.mu_pp_for_diff("a\nb")]
p [:message, t.message("context") { "failed" }.call, t._where.include?(".rb:"), t.skipped?]
e = RuntimeError.new("synthetic")
e.set_backtrace(["fixture.rb:2"])
p [:details, t.exception_details(e,"message").include?("synthetic")]
