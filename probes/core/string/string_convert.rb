# targets: String.try_convert
class StringLike
  def to_str
    "A\0B"
  end
end
class BadStringLike
  def to_str
    42
  end
end
s = +"word"
p [:same, String.try_convert(s).equal?(s)]
p [:coercion, String.try_convert(StringLike.new), String.try_convert(nil), String.try_convert(:a)]
begin
  p [:invalid, String.try_convert(BadStringLike.new)]
rescue TypeError => e
  p [:invalid, e.class]
end
