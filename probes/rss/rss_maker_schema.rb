# targets: RSS::Maker::Base#have_required_values? RSS::Maker::Base#maker RSS::Maker::Base#variable_is_set? RSS::Maker::Base.add_need_initialize_variable RSS::Maker::Base.add_other_element RSS::Maker::Base.def_array_element RSS::Maker::Base.def_classed_element RSS::Maker::Base.def_classed_element_without_accessor RSS::Maker::Base.def_classed_elements RSS::Maker::Base.def_csv_element RSS::Maker::Base.def_other_element RSS::Maker::Base.def_other_element_without_accessor RSS::Maker::Base.inherited RSS::Maker::Base.inherited_base RSS::Maker::Base.need_initialize_variables RSS::Maker::Base.other_elements RSS::Maker::ITunesBaseModel#def_class_accessor RSS::Maker::ITunesBaseModel#def_csv_accessor RSS::Maker::ITunesBaseModel#def_elements_class_accessor RSS::Maker::ITunesBaseModel#def_explicit_clean_other_accessor RSS::Maker::ITunesBaseModel#def_yes_other_accessor
require "rss"
class DummyBase; end
RSS::Maker::Base.inherited(DummyBase)
p [:empty, DummyBase::OTHER_ELEMENTS]
class SampleMaker < RSS::Maker::Base; end
c = SampleMaker
c.add_need_initialize_variable("x")
c.add_other_element("other")
c.def_other_element("foo")
c.def_other_element_without_accessor("bar")
c.def_classed_element("title")
c.def_classed_element_without_accessor("summary")
c.def_classed_elements("entry", "value", "Entries", "entries")
c.def_csv_element("counts", :integer)
c.def_array_element("child","children")
p [:metadata, c.inherited_base, c.other_elements, c.need_initialize_variables.map(&:first)]
p [:defined, c.method_defined?(:new_child), c.method_defined?(:title), c.method_defined?(:summary)]
class MakerValues < RSS::Maker::Base; end
v = MakerValues
i = RSS::Maker::ITunesChannelModel
i.def_class_accessor(v, "fixture", nil)
i.def_csv_accessor(v, "tokens")
i.def_yes_other_accessor(v, "enabled")
i.def_explicit_clean_other_accessor(v, "label")
maker = RSS::Maker::RSS20.new
item = v.new(maker)
p [:owner, item.maker.equal?(maker), item.variable_is_set?, maker.channel.cloud.have_required_values?]
item.enabled = "yes"
item.label = "clean"
item.tokens = "a,b,,c"
p [:fields, item.variable_is_set?, item.enabled?, item.label?, item.tokens]
i.def_elements_class_accessor(v, "disc", "itunes_disc", "itunes_discs", "Disc", "Discs")
p [:disc, v.method_defined?(:new_itunes_disc)]
