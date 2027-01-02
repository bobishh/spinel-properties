# targets: Object#__send Object#__send! OpenStruct#__send!
require "rubygems"
require "racc/parser"
require "racc/grammar"
require "ostruct"
word = "ocean"
record = OpenStruct.new(color: "blue")
[[word, :__send, Object], [word, :__send!, Object], [record, :__send!, OpenStruct]].each do |receiver, name, owner|
  method = receiver.public_method(name)
  raise "unexpected dispatch alias" unless method.owner.equal?(owner) && method.original_name == :__send__
end
loud = word.__send(:upcase) # outcome verified_alias
short = word.__send!(:slice, 1, 2) # outcome verified_alias
data = record.__send!(:to_h) # outcome verified_alias
raise "incorrect dispatch" unless [loud, short, data] == ["OCEAN", "ce", { color: "blue" }]
p [loud, short, data]
