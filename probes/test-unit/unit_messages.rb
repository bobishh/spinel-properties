# targets: Test::Unit::Assertions::AssertionMessage#convert Test::Unit::Assertions::AssertionMessage#template Test::Unit::Assertions::AssertionMessage#to_s Test::Unit::Assertions::AssertionMessage#user_message Test::Unit::Assertions::AssertionMessage.convert Test::Unit::Assertions::AssertionMessage.delayed_diff Test::Unit::Assertions::AssertionMessage.delayed_literal Test::Unit::Assertions::AssertionMessage.diff_target_string? Test::Unit::Assertions::AssertionMessage.ensure_diffable_string Test::Unit::Assertions::AssertionMessage.literal Test::Unit::Assertions::AssertionMessage.max_diff_target_string_size Test::Unit::Assertions::AssertionMessage.max_diff_target_string_size= Test::Unit::Assertions::AssertionMessage.maybe_container Test::Unit::Assertions::AssertionMessage.prepare_for_diff Test::Unit::Assertions::AssertionMessage.use_pp Test::Unit::Assertions::AssertionMessage.use_pp= Test::Unit::Assertions::AssertionMessage::Template#count Test::Unit::Assertions.use_pp= Test::Unit::Assertions::AssertionMessage::Template#result Test::Unit::Assertions::AssertionMessage::Template.create Test::Unit::Assertions::AssertionMessage::Literal#inspect Test::Unit::Assertions::AssertionMessage::DelayedLiteral#inspect Test::Unit::Assertions::AssertionMessage::MaybeContainer#inspect
require "test/unit/assertions"
m = Test::Unit::Assertions::AssertionMessage
Test::Unit::Assertions.use_pp = true
p [:enabled, m.use_pp]
m.use_pp = false
m.max_diff_target_string_size = 8
p [:limits, m.use_pp, m.max_diff_target_string_size, m.diff_target_string?("a"), m.diff_target_string?("12345678")]
p [:strings, m.convert([1,nil]), m.ensure_diffable_string("x"), m.prepare_for_diff("a","b"), m.delayed_diff("a","b").inspect]
p [:literal, m.literal("x").inspect, m.delayed_literal { "x" }.inspect, m.maybe_container([1,2]) { |v| v }.inspect]
t = m::Template.create("<?> vs <?>")
p [:template, t.count, t.result(["left","right"])]
msg = m.new("context", "<?>", [3])
p [:message, msg.template.count, msg.convert(4), msg.user_message, msg.to_s]
