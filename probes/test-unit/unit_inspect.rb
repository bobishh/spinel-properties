# targets: Test::Unit::Assertions::AssertionMessage::Inspector#<=> Test::Unit::Assertions::AssertionMessage::Inspector#inspect Test::Unit::Assertions::AssertionMessage::Inspector#native_inspect Test::Unit::Assertions::AssertionMessage::Inspector#object Test::Unit::Assertions::AssertionMessage::Inspector#pretty_print Test::Unit::Assertions::AssertionMessage::Inspector#pretty_print_cycle Test::Unit::Assertions::AssertionMessage::Inspector.cached_new Test::Unit::Assertions::AssertionMessage::Inspector.inspector_classes Test::Unit::Assertions::AssertionMessage::Inspector.register_inspector_class Test::Unit::Assertions::AssertionMessage::Inspector.unregister_inspector_class Test::Unit::Assertions::AssertionMessage::ArrayInspector#each Test::Unit::Assertions::AssertionMessage::ArrayInspector#inspect Test::Unit::Assertions::AssertionMessage::ArrayInspector#pretty_print Test::Unit::Assertions::AssertionMessage::ArrayInspector#pretty_print_cycle Test::Unit::Assertions::AssertionMessage::ArrayInspector.target? Test::Unit::Assertions::AssertionMessage::HashInspector#each_pair Test::Unit::Assertions::AssertionMessage::HashInspector#inspect Test::Unit::Assertions::AssertionMessage::HashInspector#pretty_print Test::Unit::Assertions::AssertionMessage::HashInspector#pretty_print_cycle Test::Unit::Assertions::AssertionMessage::HashInspector.target? Test::Unit::Assertions::AssertionMessage::NumericInspector#inspect Test::Unit::Assertions::AssertionMessage::NumericInspector#pretty_print Test::Unit::Assertions::AssertionMessage::NumericInspector#pretty_print_cycle Test::Unit::Assertions::AssertionMessage::NumericInspector.target?
require "test/unit/assertions"
require "pp"
m = Test::Unit::Assertions::AssertionMessage
i = m::Inspector
cache = {}
v = [1,nil]
a = i.cached_new(v, cache)
p [:cache, a.object.equal?(v), a.equal?(i.cached_new(v, cache)), a.native_inspect.include?("Inspector"), a.inspect, a <=> i.new([2])]
class SampleInspector
  def self.target?(v)
    false
  end
end
i.register_inspector_class(SampleInspector)
p [:registered, i.inspector_classes.include?(SampleInspector)]
i.unregister_inspector_class(SampleInspector)
p [:removed, i.inspector_classes.include?(SampleInspector)]
ar = m::ArrayInspector.new([1,nil], {})
h = m::HashInspector.new({b:2,a:1}, {})
n = m::NumericInspector.new(4,{})
p [:types, m::ArrayInspector.target?([]), m::HashInspector.target?({}), m::NumericInspector.target?(nil)]
ar.each { |item| p [:entry,item.inspect] }
h.each_pair { |k,val| p [:pair,k.inspect,val.inspect] }
[a,ar,h,n].each do |obj|
  out = +""
  q = PP.new(out)
  obj.pretty_print(q)
  obj.pretty_print_cycle(q)
  q.flush
  p [obj.class, obj.inspect, out]
end
