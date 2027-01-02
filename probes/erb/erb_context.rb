# targets: ERB#encoding ERB#filename ERB#filename= ERB#lineno ERB#lineno= ERB#location= ERB#result ERB#result_with_hash ERB#src ERB.version
require "erb"
e = ERB.new("<%= value %>:<%= __LINE__ %>")
p [:base, e.encoding.name, e.src.include?("value"), e.filename, e.lineno, ERB.version.class]
e.filename = "input.erb"
e.lineno = 4
value = "local"
p [:binding, e.filename, e.lineno, e.result(binding)]
e.location = ["replacement.erb", 9]
p [:mapping, e.filename, e.lineno, e.result_with_hash(value: false)]
begin
  ERB.new("<%= unknown_erb_local %>").result_with_hash({})
rescue NameError => err
  p [:absent, err.class, err.name]
end
