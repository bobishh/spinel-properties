def subject(mode, token)
  text = decode_string(token)
  text.force_encoding("US-ASCII") if mode == "ascii"
  text
end

def slice_literal(fields)
  text = subject(fields[1], fields[2])
  begin
    found = text.slice!(decode_string(fields[3]))
    answer = found && encoded_result(found)
  rescue Encoding::CompatibilityError
    answer = :"Encoding::CompatibilityError"
  end
  [answer, encoded_result(text)]
end

def substitute(fields)
  pattern = case fields[2]
            when "match" then /x/
            when "empty" then //
            when "lookahead" then /(?=x)/
            end
  text = subject(fields[3], fields[4])
  replacement = decode_string(fields[5])
  case fields[1]
  when "sub" then text.sub(pattern) { replacement }
  when "gsub" then text.gsub(pattern) { replacement }
  when "indexed" then text.gsub(pattern).with_index { replacement }
  when "stored"
    walker = text.gsub(pattern)
    walker.each { replacement }
  end
end

def boxed_join(values, separator)
  values.join(separator)
end

def join_numeric(fields)
  separator = decode_string(fields[2])
  ints = fields[3].split(",").map(&:to_i)
  floats = ints.map { |n| n / 2.0 }
  case fields[1]
  when "int" then ints.join(separator)
  when "float" then floats.join(separator)
  when "boxed_int" then boxed_join(ints, separator)
  when "boxed_float" then boxed_join(floats, separator)
  end
end

class JoinElement
  attr_reader :calls

  def initialize(mode, value)
    @mode = mode
    @value = value
    @calls = []
  end

  def to_str
    @calls << :to_str
    return 1 if @mode == "bad_str"
    return @value if @mode == "str" || (@mode == "second" && @calls.length > 1)
    nil
  end

  def to_ary
    @calls << :to_ary
    return 1 if @mode == "bad_ary"
    @mode == "ary" ? [@value] : nil
  end

  def to_s
    @calls << :to_s
    @value
  end
end

def join_coercion(fields)
  element = JoinElement.new(fields[1], decode_string(fields[2]))
  values = case fields[4]
           when "leading" then [element, "x"]
           when "trailing" then ["x", element]
           else [element]
           end
  result = values.join(decode_string(fields[3]))
  [element.calls, encoded_result(result)]
end

def run_request(fields)
  case fields[0]
  when "slice_literal" then slice_literal(fields)
  when "sub_encoding" then encoded_result(substitute(fields))
  when "join_numeric" then encoded_result(join_numeric(fields))
  when "join_coercion" then join_coercion(fields)
  end
end
