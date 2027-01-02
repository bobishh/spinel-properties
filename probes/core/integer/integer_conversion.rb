# targets: Integer.try_convert
class Whole
  def to_int
    35
  end
end
class InvalidWhole
  def to_int
    "35"
  end
end
p [:values, Integer.try_convert(4), Integer.try_convert(-2.9), Integer.try_convert("4"), Integer.try_convert(nil)]
p [:coerce, Integer.try_convert(Whole.new)]
begin
  p [:invalid, Integer.try_convert(InvalidWhole.new)]
rescue TypeError => e
  p [:invalid, e.class]
end
