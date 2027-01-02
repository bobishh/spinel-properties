# targets: RDoc::Markup::AttributeManager#add_html RDoc::Markup::AttributeManager#add_word_pair RDoc::Markup::AttributeManager#add_regexp_handling RDoc::Markup::AttributeManager#attributes RDoc::Markup::Attributes#bitmap_for RDoc::Markup::Attributes#regexp_handling RDoc::Markup::AttributeManager#exclusive? RDoc::Markup::Attributes#each_name_of RDoc::Markup::AttributeManager#change_attribute RDoc::Markup::AttrChanger#turn_on RDoc::Markup::AttrChanger#turn_off RDoc::Markup::AttributeManager#attribute RDoc::Markup::AttrChanger.new RDoc::Markup::AttrSpan#set_attrs RDoc::Markup::AttrSpan#[] RDoc::Markup::AttributeManager#flow RDoc::Markup::AttributeManager#mask_protected_sequences RDoc::Markup::AttributeManager#unmask_protected_sequences RDoc::Markup::AttributeManager#split_into_flow RDoc::Markup::AttributeManager#copy_string RDoc::Markup::AttributeManager#convert_attrs_matching_word_pairs RDoc::Markup::AttributeManager#convert_attrs_word_pair_map RDoc::Markup::AttributeManager#convert_attrs RDoc::Markup::AttributeManager#convert_html RDoc::Markup::AttributeManager#convert_regexp_handlings RDoc::Markup::RegexpHandling#type RDoc::Markup::RegexpHandling#text RDoc::Markup::RegexpHandling#text=
require "rubygems"
require "rdoc"
require "rdoc/markup"
m = RDoc::Markup
manager = m::AttributeManager.new
manager.add_html("strong",:BOLD)
manager.add_word_pair("{","}",:BOX)
manager.add_regexp_handling(/\bR\d+\b/,:REF)
attrs = manager.attributes
bold = attrs.bitmap_for(:BOLD)
box = attrs.bitmap_for(:BOX)
p [attrs.regexp_handling,bold,box,manager.exclusive?(bold),manager.exclusive?(box)]
attrs.each_name_of(bold|box) { |name| p name }
change = manager.change_attribute(bold,box)
p [change.turn_on,change.turn_off,manager.attribute(box,bold) == m::AttrChanger.new(box,bold)]
span = m::AttrSpan.new(8,bold)
span.set_attrs(1,3,bold)
p [span[0],span[1],span[4]]
flow = manager.flow("Use *bold* and {marks} for R3.")
p flow.map(&:class).map(&:name)
manager.mask_protected_sequences
manager.unmask_protected_sequences
p [manager.split_into_flow.size, manager.copy_string(0,3)]
text = +"*red* {box} <strong>b</strong> R5"
span = m::AttrSpan.new(text.size,0)
manager.convert_attrs_matching_word_pairs(text,span,true)
manager.convert_attrs_word_pair_map(text,span,false)
manager.convert_attrs(text,span)
manager.convert_html(text,span)
manager.convert_regexp_handlings(text,span)
p [text.delete("\0"),span[1],span[7]]
match = m::RegexpHandling.new(attrs.regexp_handling,"R3")
p [match.type,match.text]
match.text = "R7"
p match.text
