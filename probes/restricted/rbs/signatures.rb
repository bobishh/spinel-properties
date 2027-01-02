# targets: RBS::Test::CallTrace#method_name RBS::UnitTest::TypeAssertions#allow_non_simple_method_type RBS::UnitTest::TypeAssertions#allows_error RBS::UnitTest::TypeAssertions#assert_const_type RBS::UnitTest::TypeAssertions#assert_send_type RBS::UnitTest::TypeAssertions#assert_type RBS::UnitTest::TypeAssertions#break_from_block RBS::UnitTest::TypeAssertions#builder RBS::UnitTest::TypeAssertions#class_class RBS::UnitTest::TypeAssertions#env RBS::UnitTest::TypeAssertions#instance_class RBS::UnitTest::TypeAssertions#method_defs RBS::UnitTest::TypeAssertions#method_types RBS::UnitTest::TypeAssertions#pass RBS::UnitTest::TypeAssertions#refute_send_type RBS::UnitTest::TypeAssertions#send_setup RBS::UnitTest::TypeAssertions#target RBS::UnitTest::TypeAssertions#targets RBS::UnitTest::TypeAssertions#testing RBS::UnitTest::TypeAssertions#validate_simple_method_type RBS::UnitTest::TypeAssertions.included RBS::UnitTest::TypeAssertions::ClassMethods#builder RBS::UnitTest::TypeAssertions::ClassMethods#env RBS::UnitTest::TypeAssertions::ClassMethods#library RBS::UnitTest::TypeAssertions::ClassMethods#target RBS::UnitTest::TypeAssertions::ClassMethods#testing
require "rbs"
require "rbs/unit_test"
require "minitest"
class Checker < Minitest::Test
  include RBS::UnitTest::TypeAssertions
end
RBS::UnitTest::TypeAssertions.included(Checker)
Checker.library
Checker.testing("::String")
c=Checker.new("example")
p [c.env==Checker.env,c.builder==Checker.builder,c.targets,c.target==Checker.target]
p [c.instance_class,c.class_class==String.singleton_class,c.method_defs(:size).size,c.method_types(:size).map(&:to_s)]
c.testing("::Integer") { p c.instance_class }
signature=RBS::Parser.parse_method_type("() -> ::Integer")
c.validate_simple_method_type(signature)
c.send_setup(signature,"abc",:size,[],nil) { |_,e,r,err| p [e.method_name,r,err] }
p c.assert_send_type(signature,"abc",:size)
c.refute_send_type("(::Integer) -> untyped","abc",:+,1)
c.assert_const_type("::String","RUBY_VERSION")
c.assert_type("::String","")
c.allow_non_simple_method_type { c.pass("ok") }
c.allows_error(ArgumentError) { p :ok }
begin
  c.break_from_block
rescue RuntimeError => e
  p e.class
end
p c.assertions>0
