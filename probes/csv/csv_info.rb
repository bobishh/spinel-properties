# targets: CSV::FieldInfo.[] CSV::FieldInfo.inspect CSV::FieldInfo.keyword_init? CSV::FieldInfo.members CSV::FieldInfo.new CSV::FieldInfo#header CSV::FieldInfo#header= CSV::FieldInfo#index CSV::FieldInfo#index= CSV::FieldInfo#line CSV::FieldInfo#line= CSV::FieldInfo#quoted? CSV::FieldInfo#quoted?=
require "csv"
p [:definition, CSV::FieldInfo.inspect, CSV::FieldInfo.members, CSV::FieldInfo.keyword_init?]
x = CSV::FieldInfo.new(0, 1, "a", true)
p [:initial, x.header, x.line, x.index, x.quoted?, x == CSV::FieldInfo[0, 1, "a", true]]
x.header = nil
x.line = 3
x.index = 2
x.public_send(:"quoted?=", false)
p [:changed, x.to_a]
