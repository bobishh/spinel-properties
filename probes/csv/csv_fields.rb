# targets: CSV::FieldsConverter#add_converter CSV::FieldsConverter#convert CSV::FieldsConverter#each CSV::FieldsConverter#empty?
require "csv"
c = CSV::FieldsConverter.new(nil_value: "nil", empty_value: "blank")
p [:empty, c.empty?, c.convert([], [], 0)]
c.add_converter { |v, info| [v, info.index, info.header, info.line, info.quoted?] }
p [:added, c.empty?, c.each.map(&:arity)]
p [:mapped, c.convert(["a", "", nil], ["x", "x"], 3, [false, true, false])]
