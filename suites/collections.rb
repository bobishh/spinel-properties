def slice_range(shape, first, last)
  case shape
  when "inclusive" then first..last
  when "exclusive" then first...last
  when "endless" then first..
  when "beginless" then ..last
  when "beginless_exclusive" then ...last
  when "endless_exclusive" then (first...)
  end
end

def str_slice(op, fields)
  text = decode_string(fields[2])
  shape = fields[3]
  first = fields[4].to_i
  last = fields[5].to_i
  case op
  when "byteindex" then text.byteindex(decode_string(fields[6]), first)
  when "byterindex" then text.byterindex(decode_string(fields[6]), first)
  else
    case shape
    when "index"
      case op
      when "slice" then text.slice(first)
      when "slice!" then [text.slice!(first), text]
      when "byteslice" then text.byteslice(first)
      end
    when "length"
      case op
      when "slice" then text.slice(first, last)
      when "slice!" then [text.slice!(first, last), text]
      when "byteslice" then text.byteslice(first, last)
      end
    else
      range = slice_range(shape, first, last)
      case op
      when "slice" then text.slice(range)
      when "slice!" then [text.slice!(range), text]
      when "byteslice" then text.byteslice(range)
      end
    end
  end
end

def str_case(op, fields)
  text = decode_string(fields[2])
  if fields[3] == "ascii"
    case op
    when "upcase" then text.upcase(:ascii)
    when "downcase" then text.downcase(:ascii)
    when "swapcase" then text.swapcase(:ascii)
    when "capitalize" then text.capitalize(:ascii)
    end
  else
    case op
    when "upcase" then text.upcase
    when "downcase" then text.downcase
    when "swapcase" then text.swapcase
    when "capitalize" then text.capitalize
    end
  end
end

def str_format(op, fields)
  format = fields[2]
  format = format.b if fields[4] == "bin"
  format = format.dup.force_encoding("US-ASCII") if fields[4] == "ascii"
  value = value_field(fields[3])
  case op
  when "sprintf" then sprintf(format, value)
  when "%" then format % value
  end
end

def arr_ops(op, fields)
  values = value_field(fields[2])
  case op
  when "slice"
    first = fields[4].to_i
    last = fields[5].to_i
    case fields[3]
    when "index" then values.slice(first)
    when "length" then values.slice(first, last)
    else values.slice(slice_range(fields[3], first, last))
    end
  when "rotate" then values.rotate(fields[3].to_i)
  when "flatten" then values.flatten(fields[3].to_i)
  when "compact" then values.compact
  when "uniq" then values.uniq
  when "zip" then values.zip(value_field(fields[3]))
  when "bsearch_index"
    target = fields[3].to_i
    if fields[4] == "exact"
      values.bsearch_index { |value| target <=> value }
    else
      values.bsearch_index { |value| value >= target }
    end
  when "join" then values.join(decode_string(fields[3]))
  end
end

def num_ops(op, fields)
  arg = fields[3].to_i
  return decode_string(fields[2]).to_i(arg) if op == "to_i"
  if op == "float_round" || op == "float_floor" || op == "float_ceil" || op == "float_truncate"
    value = fields[2].to_f
    case op
    when "float_round" then value.round(arg)
    when "float_floor" then value.floor(arg)
    when "float_ceil" then value.ceil(arg)
    when "float_truncate" then value.truncate(arg)
    end
  else
    number = fields[2].to_i
    case op
    when "div" then number.div(arg)
    when "modulo" then number.modulo(arg)
    when "divmod" then number.divmod(arg)
    when "remainder" then number.remainder(arg)
    when "<<" then number << arg
    when ">>" then number >> arg
    when "bit_length" then number.bit_length
    when "to_s" then number.to_s(arg)
    when "round" then number.round(arg)
    when "floor" then number.floor(arg)
    when "ceil" then number.ceil(arg)
    when "truncate" then number.truncate(arg)
    end
  end
end

def hash_ops(op, fields)
  values = value_field(fields[2])
  case op
  when "merge" then values.merge(value_field(fields[3]))
  when "slice" then values.slice(value_field(fields[3]), value_field(fields[4]))
  when "except" then values.except(value_field(fields[3]), value_field(fields[4]))
  when "transform_keys"
    if fields[3] == "map"
      values.transform_keys(value_field(fields[4]))
    else
      values.transform_keys { |key| key.nil? ? :empty : key.to_s }
    end
  when "transform_values" then values.transform_values { |item| item.nil? ? :empty : item.to_s }
  when "invert" then values.invert
  when "fetch_values"
    first = value_field(fields[3])
    second = value_field(fields[4])
    if fields[5] == "default"
      values.fetch_values(first, second) { |key| key }
    else
      values.fetch_values(first, second)
    end
  when "dig" then values.dig(value_field(fields[3]), value_field(fields[4]))
  end
end

def join_part(id)
  case id
  when 0 then ""
  when 1 then "a"
  when 2 then "".b
  when 3 then "a".b
  when 4 then "é"
  when 5 then "\xff".b
  when 6 then (+"a").force_encoding("US-ASCII")
  when 7 then (+"").force_encoding("US-ASCII")
  when 8 then (+"\xff").force_encoding("US-ASCII")
  when 9 then 42
  when 10 then nil
  when 11 then []
  when 12 then ["a".b]
  when 13 then [["".b], nil]
  when 14 then ["é"]
  when 15 then ["\xff".b]
  when 16 then [nil, 1, "a"]
  when 17 then [:a, "", "abc".b]
  when 18 then true
  when 19 then false
  when 20 then 1.0
  when 21 then :foo
  when 22 then "a\x00b".b
  when 23 then ["\x00", "c"]
  when 24 then ["", 1, ["a"]]
  else raise 'Unknown join element'
  end
end

def join_encoding(fields)
  separator = join_part(fields[1].to_i)
  values = fields[2].split(',').map { |id| join_part(id.to_i) }
  encoded_result(values.join(separator))
end

def run_request(fields)
  op = fields[1]
  case fields[0]
  when "str_slice" then str_slice(op, fields)
  when "str_case" then str_case(op, fields)
  when "str_format" then str_format(op, fields)
  when "format_encoding" then encoded_result(str_format(op, fields))
  when "join_encoding" then join_encoding(fields)
  when "arr_ops" then arr_ops(op, fields)
  when "num_ops" then num_ops(op, fields)
  when "hash_ops" then hash_ops(op, fields)
  end
end
