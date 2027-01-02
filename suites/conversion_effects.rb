class ConvertedIndex
  def initialize(string, mode, value, log)
    @string = string
    @mode = mode
    @value = value
    @log = log
  end

  def to_int
    @log << :convert
    if @mode == "grow"
      @string << "d"
    elsif @mode == "shrink"
      @string.replace("a")
    end
    @value
  end
end

def trace(family, op, a, b, k)
  log = []
  index = [-1, 3, -2, 0, 1, 2, 4, 6][k]
  if family == "setbyte_conversion"
    s = +"abc"
    value = ConvertedIndex.new(s, op, a, log)
    result = s.setbyte(index, value)
    [result.equal?(value), s.bytes, log]
  else
    s = +"abcdef"
    offset = ConvertedIndex.new(s, op, index, log)
    result = s.byterindex(/./, offset)
    [result, s.bytes, log, Regexp.last_match(0)]
  end
rescue StandardError => error
  [error.class.name, s.bytes, log]
end
