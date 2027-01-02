# targets: CSV::Writer#<< CSV::Writer#headers CSV::Writer#lineno CSV::Writer#rewind CSV::InputRecordSeparator.value
require "csv"
s = +""
w = CSV.new(s, headers: ["x", "y"], write_headers: true).send(:writer)
p [:before, w.headers, w.lineno, CSV::InputRecordSeparator.value]
w << ["a,b", nil]
w << {"y" => "last"}
p [:after, w.lineno, s]
w.rewind
p [:reset, w.lineno]
