# targets: Resolv::DNS::Label.split Resolv::DNS::Label::Str#== Resolv::DNS::Label::Str#downcase Resolv::DNS::Label::Str#eql? Resolv::DNS::Label::Str#hash Resolv::DNS::Label::Str#inspect Resolv::DNS::Label::Str#string Resolv::DNS::Label::Str#to_s Resolv::DNS::Name#== Resolv::DNS::Name#[] Resolv::DNS::Name#absolute? Resolv::DNS::Name#eql? Resolv::DNS::Name#hash Resolv::DNS::Name#inspect Resolv::DNS::Name#length Resolv::DNS::Name#subdomain_of? Resolv::DNS::Name#to_a Resolv::DNS::Name#to_s Resolv::DNS::Name.create
require "resolv"
a = Resolv::DNS::Name.create("One.Example.invalid.")
b = Resolv::DNS::Name.create("one.example.invalid.")
base = Resolv::DNS::Name.create("example.invalid.")
p [:name, a.to_s, a.inspect, a.absolute?, a.length, a.to_a.map(&:to_s), a[0].to_s]
p [:compare, a == b, a.eql?(b), a.hash == b.hash, a.subdomain_of?(base), base.subdomain_of?(a)]
x = Resolv::DNS::Label::Str.new("ABC")
y = Resolv::DNS::Label::Str.new("abc")
p [:label, x.string, x.downcase, x.to_s, x.inspect, x == y, x.eql?(y), x.hash == y.hash]
p [:split, Resolv::DNS::Label.split("a.b.").map(&:to_s)]
