# targets: RBS::Test::CallTrace#method_name RBS::UnitTest::Convertibles::BlankSlate#__with_object_methods RBS::UnitTest::Convertibles::CustomRange#begin RBS::UnitTest::Convertibles::CustomRange#end RBS::UnitTest::Convertibles::CustomRange#exclude_end? RBS::UnitTest::Convertibles::Each#each RBS::UnitTest::Convertibles::ToA#to_a RBS::UnitTest::Convertibles::ToArray#to_ary RBS::UnitTest::Convertibles::ToC#to_c RBS::UnitTest::Convertibles::ToF#to_f RBS::UnitTest::Convertibles::ToHash#to_hash RBS::UnitTest::Convertibles::ToI#to_i RBS::UnitTest::Convertibles::ToIO#to_io RBS::UnitTest::Convertibles::ToInt#to_int RBS::UnitTest::Convertibles::ToPath#to_path RBS::UnitTest::Convertibles::ToR#to_r RBS::UnitTest::Convertibles::ToS#to_s RBS::UnitTest::Convertibles::ToStr#to_str RBS::UnitTest::Convertibles::ToSym#to_sym RBS::UnitTest::Spy.wrap RBS::UnitTest::Spy::WrapSpy#callback RBS::UnitTest::Spy::WrapSpy#callback= RBS::UnitTest::Spy::WrapSpy#method_name RBS::UnitTest::Spy::WrapSpy#object RBS::UnitTest::Spy::WrapSpy#wrapped_object RBS::UnitTest::WithAliases#with RBS::UnitTest::WithAliases#with_array RBS::UnitTest::WithAliases#with_bool RBS::UnitTest::WithAliases#with_boolish RBS::UnitTest::WithAliases#with_encoding RBS::UnitTest::WithAliases#with_float RBS::UnitTest::WithAliases#with_hash RBS::UnitTest::WithAliases#with_int RBS::UnitTest::WithAliases#with_interned RBS::UnitTest::WithAliases#with_io RBS::UnitTest::WithAliases#with_path RBS::UnitTest::WithAliases#with_range RBS::UnitTest::WithAliases#with_string RBS::UnitTest::WithAliases#with_untyped RBS::UnitTest::WithAliases::WithEnum#and RBS::UnitTest::WithAliases::WithEnum#and_nil RBS::UnitTest::WithAliases::WithEnum#but RBS::UnitTest::WithAliases::WithEnum#each
require "rbs"
require "rbs/unit_test"
module Values
  extend RBS::UnitTest::WithAliases
end
c = RBS::UnitTest::Convertibles
p [c::ToInt.new(-1).to_int,c::ToI.new(0).to_i,c::ToF.new(0.25).to_f]
p [c::ToC.new.to_c, c::ToR.new.to_r, c::ToSym.new(:leaf).to_sym]
p [c::ToIO.new.to_io.equal?($stdout),c::ToS.new("a").to_s,c::ToStr.new("b").to_str,c::ToPath.new("garden").to_path]
p [c::ToA.new(1,2).to_a,c::ToArray.new.to_ary,c::ToHash.new.to_hash]
items = []
c::Each.new(1,2).each { |v| items << v }
span=c::CustomRange.new(nil, 6, true)
p [span.begin,span.end,span.exclude_end?,items]
x=c::BlankSlate.new
x.__with_object_methods(:class)
p x.class
a=Values.with(1,2)
p [a.and_nil.to_a, a.and(3).to_a, a.but(1).to_a]
p [Values.with_int.count,Values.with_float.count,Values.with_string.count,Values.with_array.count,Values.with_hash.count]
p [Values.with_io.count,Values.with_path("sample").count,Values.with_encoding.count,Values.with_interned.count]
p [Values.with_bool.count, Values.with_boolish.count, Values.with_untyped.count]
Values.with_range(Values.with(1),Values.with(4)) { |r| p [r.begin,r.end] }
seen=[]
a.each { |v| seen << v }
p seen
spy=RBS::UnitTest::Spy.wrap("abc",:size)
spy.callback = ->(event) { p event.method_name }
p [spy.callback.class,spy.method_name,spy.object,spy.wrapped_object.size]
