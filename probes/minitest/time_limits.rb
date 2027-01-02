# targets: Minitest::Assertions#fail_after Minitest::Assertions#skip_until
require "minitest"
check = Minitest::Test.new("example")
p [:future, check.fail_after(3000,1,1,"later")]
begin
  check.fail_after(1970,1,1,"past")
rescue Minitest::Assertion => e
  p [:past,e.class,e.message]
end
begin
  check.skip_until(3000,1,1,"later")
rescue Minitest::Skip => e
  p [:skipped,e.class,e.message,check.skipped?]
end
