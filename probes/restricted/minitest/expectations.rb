# targets: Minitest::Expectation#ctx Minitest::Expectation#ctx= Minitest::Expectation#target Minitest::Expectation#target= Minitest::Expectation.[] Minitest::Expectation.inspect Minitest::Expectation.keyword_init? Minitest::Expectation.members Minitest::Expectation.new Minitest::Expectations#must_be Minitest::Expectations#must_be_close_to Minitest::Expectations#must_be_empty Minitest::Expectations#must_be_instance_of Minitest::Expectations#must_be_kind_of Minitest::Expectations#must_be_nil Minitest::Expectations#must_be_same_as Minitest::Expectations#must_be_silent Minitest::Expectations#must_be_within_delta Minitest::Expectations#must_be_within_epsilon Minitest::Expectations#must_equal Minitest::Expectations#must_include Minitest::Expectations#must_match Minitest::Expectations#must_output Minitest::Expectations#must_pattern_match Minitest::Expectations#must_raise Minitest::Expectations#must_respond_to Minitest::Expectations#must_throw Minitest::Expectations#path_must_exist Minitest::Expectations#path_wont_exist Minitest::Expectations#wont_be Minitest::Expectations#wont_be_close_to Minitest::Expectations#wont_be_empty Minitest::Expectations#wont_be_instance_of Minitest::Expectations#wont_be_kind_of Minitest::Expectations#wont_be_nil Minitest::Expectations#wont_be_same_as Minitest::Expectations#wont_be_within_delta Minitest::Expectations#wont_be_within_epsilon Minitest::Expectations#wont_equal Minitest::Expectations#wont_include Minitest::Expectations#wont_match Minitest::Expectations#wont_pattern_match Minitest::Expectations#wont_respond_to Minitest::Spec::DSL::InstanceMethods#_ Minitest::Spec::DSL::InstanceMethods#expect Minitest::Spec::DSL::InstanceMethods#value
require "minitest/benchmark"
Minitest::Assertions.diff = nil
ctx = Minitest::Spec.new("example")
klass = Minitest::Expectation
p [klass.inspect,klass.members,klass.keyword_init?]
e = klass.new
e.target = 5
e.ctx = ctx
p [klass[e.target,e.ctx] == e, e.ctx.equal?(ctx)]
e.must_equal(5)
e.must_be(:>,4)
e.must_be_close_to(5.001,0.1)
e.must_be_within_delta(5,0.1)
e.must_be_within_epsilon(5,0.1)
e.must_be_instance_of(Integer)
e.must_be_kind_of(Numeric)
e.must_be_same_as(5)
e.must_respond_to(:abs)
e.wont_respond_to(:join)
e.wont_equal(9)
e.wont_be(:<,0)
e.wont_be_close_to(9)
e.wont_be_within_delta(7,0.1)
e.wont_be_within_epsilon(7,0.1)
e.wont_be_instance_of(String)
e.wont_be_kind_of(Symbol)
e.wont_be_same_as(7)
e.wont_be_nil
ctx.expect(nil).must_be_nil
ctx.value([]).must_be_empty
ctx._([1]).wont_be_empty
ctx._([1]).must_include(1)
ctx._([1]).wont_include(2)
ctx._("abcd").must_match(/ab/)
ctx._("abcd").wont_match(/xy/)
ctx._(".").path_must_exist
ctx._("missing").path_wont_exist
ctx._ { 1+2 }.must_be_silent
ctx._ { puts "leaf" }.must_output("leaf\n")
ctx._ { raise ArgumentError }.must_raise(ArgumentError)
ctx._ { throw :hit }.must_throw(:hit)
ctx._ { [1] => [Integer] }.must_pattern_match
ctx._ { [1] => [String] }.wont_pattern_match
p ctx.assertions
