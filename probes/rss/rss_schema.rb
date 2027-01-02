# targets: RSS::Element.add_have_children_element RSS::Element.add_need_initialize_variable RSS::Element.add_plural_form RSS::Element.add_to_element_method RSS::Element.content_setup RSS::Element.def_corresponded_attr_reader RSS::Element.def_corresponded_attr_writer RSS::Element.get_attributes RSS::Element.have_children_elements RSS::Element.have_content? RSS::Element.inherited RSS::Element.inherited_base RSS::Element.install_get_attribute RSS::Element.install_model RSS::Element.install_must_call_validator RSS::Element.install_ns RSS::Element.models RSS::Element.must_call_validators RSS::Element.need_initialize_variables RSS::Element.need_parent? RSS::Element.plural_forms RSS::Element.required_prefix RSS::Element.required_uri RSS::Element.tag_name RSS::Element.to_element_methods RSS::Utils::InheritedReader#inherited_array_reader RSS::Utils::InheritedReader#inherited_hash_reader RSS::Utils::InheritedReader#inherited_reader
require "rss"
class FixtureElement < RSS::Element
  NSPOOL = {}
  ELEMENTS = []
end
class DummySchema; end
RSS::Element.inherited(DummySchema)
p [:inherited, DummySchema.const_defined?(:MODELS)]
c = FixtureElement
p [:start, c.tag_name, c.inherited_base, c.required_prefix, c.required_uri, c.need_parent?, c.have_content?]
c.content_setup
c.def_corresponded_attr_reader("fixture")
c.def_corresponded_attr_writer("fixture")
x = c.new
x.fixture = "A & B"
p [:methods, x.fixture, c.have_content?]
c.install_ns("f","urn:fixture")
begin
  c.install_ns("f","urn:duplicate")
rescue RSS::Error => e
  p [:duplicate, e.class]
end
c.install_get_attribute("token", "", false)
c.install_model("child", "", "*", "children", true)
c.install_must_call_validator("f", "urn:fixture")
c.add_plural_form("child", "children")
c.add_to_element_method("child_to_element")
c.add_have_children_element("child","children")
c.add_need_initialize_variable("enabled")
p [:model, c.models, c.get_attributes, c.must_call_validators, c.plural_forms]
p [:elements, c.have_children_elements, c.to_element_methods, c.need_initialize_variables]
p [:readers, c.inherited_array_reader("MODELS"), c.inherited_hash_reader("PLURAL_FORMS")]
p [:direct, c.inherited_reader("MODELS") { |a,b| a + b }]
