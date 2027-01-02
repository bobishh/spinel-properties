# targets: Test::Unit::Priority#priority_setup Test::Unit::Priority#priority_teardown Test::Unit::Priority.available_values Test::Unit::Priority.default Test::Unit::Priority.default= Test::Unit::Priority.disable Test::Unit::Priority.enable Test::Unit::Priority.enabled? Test::Unit::Priority.included Test::Unit::Priority::ClassMethods#priority Test::Unit::Priority::Checker.available_priorities Test::Unit::Priority::Checker.have_priority? Test::Unit::Priority::Checker.need_to_run? Test::Unit::Priority::Checker.run_priority_must? Test::Unit::Priority::Checker.run_priority_never? Test::Unit::Priority::Checker.run_priority_high? Test::Unit::Priority::Checker.run_priority_important? Test::Unit::Priority::Checker.run_priority_normal? Test::Unit::Priority::Checker.run_priority_low? Test::Unit::Priority::Checker#test
require "test/unit/testcase"
class FixturePriority < Test::Unit::TestCase; end
pmod = Test::Unit::Priority
pmod.included(FixturePriority)
pmod.default = :normal
pmod.enable
p [:enabled, pmod.enabled?, pmod.default, pmod.available_values.sort]
pmod.disable
FixturePriority.priority(:must, :probe)
t = FixturePriority.new("probe")
p [:disabled, pmod.enabled?, t.priority_setup, t.priority_teardown]
c = pmod::Checker
p [:known, c.available_priorities.sort, c.have_priority?(:must), c.have_priority?(:missing), c.new(t).test.equal?(t)]
p [:fixed, c.need_to_run?(t), c.run_priority_must?(t), c.run_priority_never?(t)]
rows = []
2.times do
  srand(19)
  rows << [c.run_priority_important?(t), c.run_priority_high?(t), c.run_priority_normal?(t), c.run_priority_low?(t)]
end
p [:seeded, rows.first == rows.last]
