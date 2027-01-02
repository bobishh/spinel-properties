# targets: Rinda::DRbObjectTemplate#=== Rinda::SimpleRenewer#renew Rinda::Template#=== Rinda::Template#match Rinda::Tuple#[] Rinda::Tuple#each Rinda::Tuple#fetch Rinda::Tuple#size Rinda::Tuple#value
require "rinda/rinda"
a = Rinda::Tuple.new([:item, 42])
h = Rinda::Tuple.new({"key"=>nil})
[a, h].each do |t|
  seen = []
  t.each { |k,v| seen << [k, v] }
  p [:values, t.size, t.value, t[0], seen]
end
p [:fetch, a.fetch(-1), h.fetch("key")]
template = Rinda::Template.new([:item, Integer])
p [:match, template.match(a), template === h, template === [:item, false]]
begin
  Rinda::Tuple.new({key: 1})
rescue Rinda::InvalidHashTupleKey => e
  p [:bad_key, e.class]
end
p [:renew, Rinda::SimpleRenewer.new(0).renew, Rinda::SimpleRenewer.new.renew]
ref = Struct.new(:__drburi, :__drbref).new("local", 1)
p [:template, Rinda::DRbObjectTemplate.new("local", 1) === ref, Rinda::DRbObjectTemplate.new("other") === ref]
