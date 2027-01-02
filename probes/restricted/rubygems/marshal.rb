# targets: Gem::SafeMarshal.safe_load Gem::SafeMarshal.load Gem::SafeMarshal::Reader#read! Gem::SafeMarshal::Elements::Array#elements Gem::SafeMarshal::Elements::Integer#int Gem::SafeMarshal::Elements::Float#string Gem::SafeMarshal::Elements::Bignum#sign Gem::SafeMarshal::Elements::Bignum#data Gem::SafeMarshal::Elements::String#str Gem::SafeMarshal::Elements::Hash#pairs Gem::SafeMarshal::Elements::HashWithDefaultValue#default Gem::SafeMarshal::Visitors::StreamPrinter#visit Gem::SafeMarshal::Visitors::Visitor#visit Gem::SafeMarshal::Visitors::ToRuby#inspect Gem::SafeMarshal::Visitors::ToRuby#visit Gem::SafeMarshal::Elements::Symbol#name Gem::SafeMarshal::Elements::SymbolLink#offset Gem::SafeMarshal::Elements::WithIvars#object Gem::SafeMarshal::Elements::WithIvars#ivars Gem::SafeMarshal::Elements::ObjectLink#offset Gem::SafeMarshal::Elements::UserMarshal#name Gem::SafeMarshal::Elements::UserMarshal#data Gem::SafeMarshal::Elements::UserDefined#name Gem::SafeMarshal::Elements::UserDefined#binary_string Gem::SafeMarshal::Elements::Object#name Gem::SafeMarshal::Elements::UserClass#name Gem::SafeMarshal::Elements::UserClass#wrapped_object
require "rubygems"
require "rubygems/safe_marshal"
require "rubygems/safe_marshal/visitors/stream_printer"
require "stringio"
sm = Gem::SafeMarshal
sample = [1,1.25,2**70,"abc".b,Hash.new(8)]
input = Marshal.dump(sample)
p sm.safe_load(input),sm.load(input)
root = sm::Reader.new(StringIO.new(input)).read!
i,f,b,s,h = root.elements
p i.int,f.string,b.sign,b.data.bytes,s.str,h.pairs,h.default.int
txt = StringIO.new
sm::Visitors::StreamPrinter.new(txt,indent:" ").visit(root)
p txt.string.lines.count
sm::Visitors::Visitor.new.visit(root)
visitor = sm::Visitors::ToRuby.new(permitted_classes:[],permitted_symbols:[],permitted_ivars:{})
p visitor.inspect.include?("ToRuby"),visitor.visit(root)
shared = "shared"
items = sm::Reader.new(StringIO.new(Marshal.dump([:name,:name,shared,shared,Gem::Version.new("2"),Time.at(10).utc,Object.new]))).read!.elements
sym,ref,object,link,version,time,plain = items
p sym.name,ref.offset,object.object.str,object.ivars.length,link.offset
version = version.object if version.is_a?(sm::Elements::WithIvars)
plain = plain.object if plain.is_a?(sm::Elements::WithIvars)
p version.name.name,version.data.class.name,time.object.name.name,time.object.binary_string.bytesize,plain.name.name
class FixtureArray < Array
end
sub = sm::Reader.new(StringIO.new(Marshal.dump(FixtureArray.new([1])))).read!
p sub.name.name,sub.wrapped_object.elements.first.int
