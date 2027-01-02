# targets: OpenStruct#[] OpenStruct#[]= OpenStruct#dig OpenStruct#dig! OpenStruct#delete_field OpenStruct#delete_field! OpenStruct#table OpenStruct#to_h OpenStruct#to_h! OpenStruct#each_pair OpenStruct#each_pair!
require "ostruct"
o = OpenStruct.new("key" => [false, {inner: 7}], gone: nil)
o[:extra] = 2
p [:keys, o["extra"], o[:missing], o.dig("key", 1, :inner), o.dig!(:key, 4)]
p [:pairs, o.each_pair.to_a, o.each_pair!.to_a, o.to_h, o.to_h!, o.table]
p [:delete, o.delete_field(:gone), o.delete_field!(:extra), o.delete_field(:extra) { :absent }]
begin
  o.delete_field(:gone)
rescue NameError => e
  p [:missing, e.class]
end
