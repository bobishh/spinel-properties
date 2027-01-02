# targets: Method#inspect Method#to_s Method#source_location
class MethodSource
  def token(a, opt: nil)
    [a, opt]
  end
  alias read token
end
s = MethodSource.new
[s.method(:token), s.method(:read), "x".method(:upcase)].each do |m|
  loc = m.source_location
  p [:source, loc && loc[0] == __FILE__, loc && loc[1]]
  p [:description, m.inspect.start_with?("#<Method:"), m.inspect.include?(m.name.to_s), m.to_s == m.inspect]
end
