# targets: Proc#ruby2_keywords
def keyword_sink(x, limit:)
  [x, limit]
end
forward = proc { |*args| keyword_sink(*args) }
p [:same, forward.ruby2_keywords.equal?(forward)]
p [:keyword, forward.call(4, limit: 3)]
begin
  forward.call(4, {limit: 3})
rescue ArgumentError => e
  p [:positional, e.class]
end
