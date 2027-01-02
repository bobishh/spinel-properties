# targets: RSS::BaseModel#install_date_element RSS::BaseModel#install_have_attribute_element RSS::BaseModel#install_have_child_element RSS::BaseModel#install_have_children_element RSS::BaseModel#install_text_element RSS::ITunesModelUtils#def_class_accessor RSS::ITunesModelUtils#def_element_class_accessor RSS::ITunesModelUtils#def_elements_class_accessor
require "rss"
class SampleFields < RSS::Element
  ELEMENTS = []
end
c = SampleFields
c.install_date_element("stamp", "urn:test", "?")
c.install_text_element("label", "urn:test", "?")
c.install_have_attribute_element("note", "urn:test", "?")
c.install_have_child_element("nested", "urn:test", "?")
c.install_have_children_element("entry", "urn:test", "*", "entry", "entries")
i = RSS::ITunesBaseModel
i.def_class_accessor(c,"custom",nil)
i.def_element_class_accessor(c,"flag","itunes_flag","ITunesFlag")
i.def_elements_class_accessor(c,"art","itunes_art","ITunesArt","arts")
x = c.new
p [:empty, x.entries, x.itunes_arts, x.nested, x.itunes_flag]
x.label = "<x>"
x.stamp = Time.utc(2024,2,29)
x.itunes_custom = "sample"
p [:set, x.label, x.stamp.year, x.itunes_custom, c.models.size]
