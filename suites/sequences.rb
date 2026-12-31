def str_pad_lines(op, fields)
  text = decode_string(fields[2])
  case op
  when "ljust", "rjust", "center"
    width = fields[3].to_i
    if fields[4] == "default"
      case op
      when "ljust" then text.ljust(width)
      when "rjust" then text.rjust(width)
      when "center" then text.center(width)
      end
    else
      pad = decode_string(fields[4])
      case op
      when "ljust" then text.ljust(width, pad)
      when "rjust" then text.rjust(width, pad)
      when "center" then text.center(width, pad)
      end
    end
  when "lines", "each_line"
    separator = decode_value(fields[3])
    chomp = fields[4] == "true"
    if op == "lines"
      text.lines(separator, chomp: chomp)
    else
      lines = []
      text.each_line(separator, chomp: chomp) { |line| lines << line }
      lines
    end
  when "reverse" then text.reverse
  when "succ" then text.succ
  when "next" then text.next
  end
end

def range_ops(op, fields)
  first = decode_value(fields[2])
  last = decode_value(fields[3])
  span = fields[4] == "inclusive" ? (first..last) : (first...last)
  case op
  when "to_a" then span.to_a
  when "size" then span.size
  when "count" then span.count
  when "include?" then span.include?(decode_value(fields[5]))
  when "cover?" then span.cover?(decode_value(fields[5]))
  when "step"
    stepped = []
    span.step(fields[5].to_i) { |item| stepped << item }
    stepped
  when "first"
    fields[5] == "default" ? span.first : span.first(fields[5].to_i)
  when "last"
    fields[5] == "default" ? span.last : span.last(fields[5].to_i)
  when "minmax" then span.minmax
  when "bsearch"
    target = decode_value(fields[5])
    if fields[6] == "exact"
      span.bsearch { |item| target <=> item }
    else
      span.bsearch { |item| item >= target }
    end
  end
end

def enum_ops(op, fields)
  values = fields[2].split(",").map { |token| decode_value(token) }
  case op
  when "tally" then values.tally
  when "group_by" then values.group_by { |item| item.to_s.length }
  when "chunk" then values.chunk { |item| item.nil? ? nil : item.to_s.length }.to_a
  when "slice_when" then values.slice_when { |left, right| left == right }.to_a
  when "slice_before" then values.slice_before { |item| item.nil? }.to_a
  when "each_cons"
    groups = []
    values.each_cons(fields[3].to_i) { |group| groups << group }
    groups
  when "each_slice"
    groups = []
    values.each_slice(fields[3].to_i) { |group| groups << group }
    groups
  when "minmax" then values.minmax
  when "minmax_by" then values.minmax_by { |item| item.to_s.length }
  when "flat_map" then values.flat_map { |item| item.nil? ? [] : [item, item] }
  when "filter_map" then values.filter_map { |item| item.nil? ? false : item }
  when "take_while" then values.take_while { |item| !item.nil? }
  when "drop_while" then values.drop_while { |item| !item.nil? }
  end
end

def str_scrub_conv(op, fields)
  text = decode_string(fields[2])
  case op
  when "scrub_default" then text.scrub
  when "scrub_replacement" then text.scrub(decode_string(fields[3]))
  when "scrub_block"
    rejected = []
    cleaned = text.scrub do |bad|
      rejected << bad
      "?"
    end
    [cleaned, rejected]
  when "valid_encoding?" then text.valid_encoding?
  when "chars" then text.chars
  when "codepoints" then text.codepoints
  end
end

def scrub_boxed(op, fields)
  # A heterogeneous Array keeps the receiver boxed in every overflow mode.
  text = [decode_string(fields[2]), :other][0]
  replacement = decode_string(fields[3])
  rejected = []
  cleaned = case op
            when "block"
              text.scrub { |bad| rejected << bad.bytes; replacement }
            when "nil"
              text.scrub(nil) { |bad| rejected << bad.bytes; replacement }
            when "both"
              text.scrub(replacement) { |bad| rejected << bad.bytes; replacement }
            end
  encoded_result(cleaned) + [rejected]
end

def run_request(fields)
  op = fields[1]
  case fields[0]
  when "str_pad_lines" then str_pad_lines(op, fields)
  when "range_ops" then range_ops(op, fields)
  when "enum_ops" then enum_ops(op, fields)
  when "str_scrub_conv" then str_scrub_conv(op, fields)
  when "scrub_boxed" then scrub_boxed(op, fields)
  end
end
