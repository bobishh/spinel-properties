def decode_time(field)
  parts = field.split(",")
  if parts[0] == "utc"
    Time.utc(parts[1].to_i, parts[2].to_i, parts[3].to_i, parts[4].to_i, parts[5].to_i, parts[6].to_i)
  else
    Time.at(parts[1].to_i, parts[2].to_i)
  end
end

def time_ops(op, fields)
  time = decode_time(fields[2])
  case op
  when "utc", "at" then time
  when "strftime" then time.strftime(decode_string(fields[3]))
  when "+" then time + decode_value(fields[3])
  when "-offset" then time - decode_value(fields[3])
  when "-time" then time - decode_time(fields[3])
  when "<=>" then time <=> decode_time(fields[3])
  when "round" then time.round(fields[3].to_i)
  when "floor" then time.floor(fields[3].to_i)
  when "ceil" then time.ceil(fields[3].to_i)
  when "wday" then time.wday
  when "yday" then time.yday
  when "weekdays"
    [time.monday?, time.tuesday?, time.wednesday?, time.thursday?, time.friday?, time.saturday?, time.sunday?]
  end
end

def set_ops(op, fields)
  left = Set.new(decode_list(fields[2]))
  case op
  when "include?" then left.include?(decode_value(fields[3]))
  when "flatten"
    middle = Set.new
    middle.add(Set.new(decode_list(fields[4])))
    left.add(Set.new(decode_list(fields[3])))
    left.add(middle)
    left.flatten
  when "keep_if"
    target = decode_value(fields[3])
    returned = left.keep_if { |item| item == target }
    [returned.equal?(left), left]
  when "reject!"
    target = decode_value(fields[3])
    returned = left.reject! { |item| item == target }
    [returned.nil?, returned.equal?(left), left]
  else
    right = Set.new(decode_list(fields[3]))
    case op
    when "|" then left | right
    when "&" then left & right
    when "-" then left - right
    when "^" then left ^ right
    when "==" then left == right
    when "subset?" then left.subset?(right)
    when "proper_subset?" then left.proper_subset?(right)
    when "superset?" then left.superset?(right)
    when "disjoint?" then left.disjoint?(right)
    end
  end
end

PairStruct = Struct.new(:a, :b)
PairData = Data.define(:a, :b)

def build_record(kind, a, b)
  if kind == "struct"
    PairStruct.new(a, b)
  else
    PairData.new(a, b)
  end
end

def struct_data(op, fields)
  kind = fields[2]
  a = decode_value(fields[3])
  b = decode_value(fields[4])
  case op
  when "to_a"
    PairStruct.new(a, b).to_a
  when "values_at"
    record = PairStruct.new(a, b)
    record.values_at(fields[5].to_i, fields[6].to_i)
  when "dig"
    record = PairStruct.new(a, [b])
    record.dig(decode_value(fields[5]), fields[6].to_i)
  when "with"
    record = PairData.new(a, b)
    changed = case fields[5]
    when "a" then record.with(a: decode_value(fields[6]))
    when "b" then record.with(b: decode_value(fields[6]))
    when "both" then record.with(a: decode_value(fields[6]), b: decode_value(fields[7]))
    when "none" then record.with
    when "unknown" then record.with(c: decode_value(fields[6]))
    end
    [changed.deconstruct, record.deconstruct]
  else
    record = build_record(kind, a, b)
    case op
    when "==", "eql?"
      other = build_record(fields[5], decode_value(fields[6]), decode_value(fields[7]))
      op == "==" ? record == other : record.eql?(other)
    when "to_h" then record.to_h
    when "deconstruct" then record.deconstruct
    when "deconstruct_keys"
      keys = fields[5] == "all" ? nil : decode_list(fields[5])
      record.deconstruct_keys(keys)
    when "members" then record.members
    end
  end
end

def parse_ops(op, fields)
  text = decode_string(fields[2])
  case op
  when "hex" then text.hex
  when "oct" then text.oct
  when "to_f" then text.to_f
  when "Integer" then Integer(text, fields[3].to_i, exception: false)
  when "Float" then Float(text, exception: false)
  when "sum" then text.sum(fields[3].to_i)
  end
end

def run_request(fields)
  op = fields[1]
  case fields[0]
  when "time_ops" then time_ops(op, fields)
  when "set_ops" then set_ops(op, fields)
  when "struct_data" then struct_data(op, fields)
  when "parse_ops" then parse_ops(op, fields)
  end
end
