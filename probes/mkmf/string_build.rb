# targets: String#funcall_style String#quote String#sans_arguments String#tr_cpp String#unspace
require "mkmf"
["", "file", "two words\t", "foo(int)", "(a)", "a/** b.h"].each do |s|
  p [:build, s, s.funcall_style, s.quote, s.sans_arguments, s.tr_cpp, s.unspace]
end
