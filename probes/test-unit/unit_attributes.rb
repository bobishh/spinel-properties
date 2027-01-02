# targets: Test::Unit::Attribute::ClassMethods#method_added
require "test/unit/testcase"
class AttributeExamples
  include Test::Unit::Attribute
end
k = AttributeExamples
k.attribute(:grade,3,keep: true)
k.attribute(:scope,"first")
k.method_added("first")
k.method_added("second")
p [:first,k.attributes("first")[:grade],k.attributes("first")[:scope]]
p [:second,k.attributes("second")[:grade],k.attributes("second")[:scope]]
