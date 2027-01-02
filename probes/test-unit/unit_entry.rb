# targets: Test::Unit.at_exit Test::Unit.at_start Test::Unit.run= Test::Unit.run? Test::Unit.run_at_exit_hooks Test::Unit.run_at_start_hooks Test::Unit::AutoRunnerLoader.check
require "test/unit"
Test::Unit::AutoRunner.need_auto_run = false
unit = Test::Unit
begin
  unit.run = false
  p [:flag, unit.run?, unit::AutoRunner.need_auto_run?]
ensure
  unit.run = true
end
p [:disabled, unit.run?, unit::AutoRunner.need_auto_run?]
loader = unit::AutoRunnerLoader
p [:loader, loader.check(unit::TestCase, "helper"), loader.check(unit::TestCase, "test_local"), loader.check(unit::TestCase, "test_local")]
events = []
unit.at_start { events << :first }
unit.at_start { events << :second }
unit.at_exit { events << :third }
unit.at_exit { events << :last }
unit.run_at_start_hooks
p [:start, events]
unit.run_at_exit_hooks
p [:finished, events, unit.run?]
