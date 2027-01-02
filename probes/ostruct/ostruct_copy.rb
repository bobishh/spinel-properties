# targets: OpenStruct#== OpenStruct#eql? OpenStruct#dup! OpenStruct#clone! OpenStruct#freeze OpenStruct#freeze! OpenStruct#hash OpenStruct#hash! OpenStruct#inspect OpenStruct#inspect! OpenStruct#to_s OpenStruct#to_s!
require "ostruct"
a = OpenStruct.new(value: 1)
b = OpenStruct.new(value: 1.0)
p [:compare, a == b, a.eql?(b), a.hash == a.hash!, a.hash == a.dup!.hash]
p [:text, a.inspect, a.inspect!, a.to_s, a.to_s!]
a.freeze
p [:copy, a.dup!.frozen?, a.clone!.frozen?, b.freeze!.frozen?]
begin
  a[:value] = 3
rescue FrozenError => e
  p [:locked, e.class, a.value]
end
