# targets: Minitest::Spec::DSL#after Minitest::Spec::DSL#before Minitest::Spec::DSL#children Minitest::Spec::DSL#create Minitest::Spec::DSL#desc Minitest::Spec::DSL#describe_stack Minitest::Spec::DSL#inspect Minitest::Spec::DSL#it Minitest::Spec::DSL#let Minitest::Spec::DSL#name Minitest::Spec::DSL#nuke_test_methods! Minitest::Spec::DSL#register_spec_type Minitest::Spec::DSL#spec_type Minitest::Spec::DSL#specify Minitest::Spec::DSL#subject Minitest::Spec::DSL#to_s Minitest::Spec::DSL.extended Module#infect_an_assertion
require "minitest/spec"
Minitest.seed = 3
spec=Minitest::Spec
spec::DSL.extended(Class.new)
spec.register_spec_type(/fixture/,spec)
p [spec.spec_type("fixture")==spec,spec.describe_stack.empty?]
example=spec.create("custom","group")
p [spec.children.include?(example),example.name,example.desc,example.inspect,example.to_s]
example.nuke_test_methods!
example.before { @count=1 }
example.after { @count=nil }
example.let(:item) { @count+1 }
example.subject { item*2 }
example.it("doubles") { assert_equal 4,subject }
example.specify("resets") { assert_equal 2,item }
p example.runnable_methods.sort.map { |method| example.new(method).run.passed? }
mod=Module.new
mod.infect_an_assertion(:assert_equal,:matches_value)
p mod.instance_methods(false)
