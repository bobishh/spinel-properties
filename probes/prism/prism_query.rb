# targets: Prism::StringQuery#constant? Prism::StringQuery#local? Prism::StringQuery#method_name? Prism::StringQuery#string Prism::StringQuery.constant? Prism::StringQuery.local? Prism::StringQuery.method_name?
require "prism"
["", "foo", "ABC", "foo?", "a b", "é", "[]=", "2a"].each do |s|
  q = Prism::StringQuery.new(s)
  p [:query, q.string, q.local?, q.constant?, q.method_name?]
  p [:direct, s, Prism::StringQuery.local?(s), Prism::StringQuery.constant?(s), Prism::StringQuery.method_name?(s)]
end
