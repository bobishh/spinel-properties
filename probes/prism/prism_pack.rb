# targets: Prism::Pack.parse Prism::Pack::Directive#describe Prism::Pack::Directive#endian Prism::Pack::Directive#length Prism::Pack::Directive#length_type Prism::Pack::Directive#signed Prism::Pack::Directive#size Prism::Pack::Directive#source Prism::Pack::Directive#type Prism::Pack::Directive#variant Prism::Pack::Directive#version Prism::Pack::Format#describe Prism::Pack::Format#directives Prism::Pack::Format#encoding
require "prism"
["C2n*", "U*", "s<3", "?"].each do |template|
  begin
    fmt = Prism::Pack.parse(:v3_2_0, :pack, template)
    p [:format, template, fmt.encoding, fmt.describe]
    fmt.directives.each do |d|
      p [:directive, d.source, d.version, d.variant, d.type, d.signed, d.endian, d.size, d.length, d.length_type, d.describe]
    end
  rescue ArgumentError => e
    p [:invalid, template, e.class]
  end
end
