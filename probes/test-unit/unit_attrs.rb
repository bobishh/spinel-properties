# targets: Test::Unit::Attribute#[] Test::Unit::Attribute#attributes Test::Unit::Attribute.included Test::Unit::Attribute::BaseClassMethods#attributes_table Test::Unit::Attribute::ClassMethods#attribute Test::Unit::Attribute::ClassMethods#attribute_observers Test::Unit::Attribute::ClassMethods#attributes Test::Unit::Attribute::ClassMethods#attributes_table Test::Unit::Attribute::ClassMethods#current_attribute Test::Unit::Attribute::ClassMethods#current_attributes Test::Unit::Attribute::ClassMethods#find_attribute Test::Unit::Attribute::ClassMethods#method_added Test::Unit::Attribute::ClassMethods#register_attribute_observer Test::Unit::Attribute::ClassMethods#set_attributes Test::Unit::Attribute::StringifyKeyHash#[] Test::Unit::Attribute::StringifyKeyHash#[]= Test::Unit::Attribute::StringifyKeyHash#key? Test::Unit::Attribute::StringifyKeyHash.stringify Test::Unit::AttributeMatcher#match? Test::Unit::AttributeMatcher#method_missing
require "test/unit/testcase"
require "test/unit/attribute-matcher"
u = Test::Unit
k = u::Attribute::StringifyKeyHash
h = k.new
h[:x] = false
p [:symbol, h["x"], h.key?(:x), h.key?(:y), k.stringify(:x)]
class SampleAttribute < Test::Unit::TestCase
  include Test::Unit::Attribute
  def initialize
    @method_name = "fixture"
  end
end
u::Attribute.included(SampleAttribute)
c = SampleAttribute
events = []
c.register_attribute_observer(:grade) { |*args| events << args.last.to_s }
c.attribute(:grade, 3, {keep: true})
p [:before, c.current_attribute(:grade)[:value], c.current_attributes.key?(:grade), c.attribute_observers(:grade).size]
c.method_added("fixture")
c.set_attributes("fixture", {grade: 4})
x = c.new
p [:attrs, x[:grade], x.attributes[:grade], c.attributes("fixture")[:grade], c.attributes_table.size, c.find_attribute("fixture", :grade), events]
p [:base, Object.new.extend(u::Attribute::BaseClassMethods).attributes_table]
m = u::AttributeMatcher.new(x)
p [:match, m.match?("grade == 4"), m.match?("missing"), m.method_missing(:grade)]
