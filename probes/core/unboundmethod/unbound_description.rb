# targets: UnboundMethod#source_location UnboundMethod#inspect UnboundMethod#to_s
class UnboundText
  def first(x)
    x
  end
  alias second first
end
[UnboundText.instance_method(:second), String.instance_method(:upcase)].each do |m|
  loc = m.source_location
  p [:source, loc && loc[0] == __FILE__, loc && loc[1]]
  p [:description, m.inspect.start_with?("#<UnboundMethod:"), m.inspect.include?(m.name.to_s), m.to_s == m.inspect]
end
