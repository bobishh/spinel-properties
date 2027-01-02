# targets: Regexp.try_convert
class Pattern
  def to_regexp
    /ab/i
  end
end
class WrongPattern
  def to_regexp
    "ab"
  end
end
re = /ab/
p [:implicit, Regexp.try_convert(re).equal?(re), Regexp.try_convert("ab"), Regexp.try_convert(nil)]
p [:protocol, Regexp.try_convert(Pattern.new)]
begin
  p [:invalid, Regexp.try_convert(WrongPattern.new)]
rescue TypeError => e
  p [:invalid, e.class]
end
