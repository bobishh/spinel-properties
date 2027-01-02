# targets: RSS::ConversionError#from RSS::ConversionError#string RSS::ConversionError#to RSS::MissingAttributeError#attribute RSS::MissingAttributeError#tag RSS::MissingTagError#parent RSS::MissingTagError#tag RSS::NSError#prefix RSS::NSError#tag RSS::NSError#uri RSS::NotAvailableValueError#attribute RSS::NotAvailableValueError#tag RSS::NotAvailableValueError#value RSS::NotExpectedTagError#parent RSS::NotExpectedTagError#tag RSS::NotExpectedTagError#uri RSS::NotSetError#name RSS::NotSetError#variables RSS::NotWellFormedError#element RSS::NotWellFormedError#line RSS::OverlappedPrefixError#prefix RSS::TooMuchTagError#parent RSS::TooMuchTagError#tag RSS::UnknownConversionMethodError#from RSS::UnknownConversionMethodError#to RSS::UnknownTagError#tag RSS::UnknownTagError#uri RSS::UnsupportedMakerVersionError#version
require "rss"
e=RSS::ConversionError.new("string", "to", "from")
p [e.class,e.from,e.string,e.to]
e=RSS::MissingAttributeError.new("tag", "attribute")
p [e.class,e.attribute,e.tag]
e=RSS::MissingTagError.new("tag", "parent")
p [e.class,e.parent,e.tag]
e=RSS::NSError.new("tag", "prefix", "require_uri")
p [e.class,e.prefix,e.tag,e.uri]
e=RSS::NotAvailableValueError.new("tag", "value", "attribute")
p [e.class,e.attribute,e.tag,e.value]
e=RSS::NotExpectedTagError.new("tag", "uri", "parent")
p [e.class,e.parent,e.tag,e.uri]
e=RSS::NotSetError.new("name", ["first","last"])
p [e.class,e.name,e.variables]
e=RSS::NotWellFormedError.new(2, "element")
p [e.class,e.element,e.line]
e=RSS::OverlappedPrefixError.new("prefix")
p [e.class,e.prefix]
e=RSS::TooMuchTagError.new("tag", "parent")
p [e.class,e.parent,e.tag]
e=RSS::UnknownConversionMethodError.new("to", "from")
p [e.class,e.from,e.to]
e=RSS::UnknownTagError.new("tag", "uri")
p [e.class,e.tag,e.uri]
e=RSS::UnsupportedMakerVersionError.new("version")
p [e.class,e.version]
