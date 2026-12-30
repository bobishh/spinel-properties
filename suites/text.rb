# frozen_string_literal: true
# One input per line, no eval. Keep slow compilation outside the generator.
def string_value(value)
  value ? [value.bytes, value.encoding.name] : nil
end

def string_fields(values)
  values.map { |value| string_value(value) }
end

def partition_probe(text, pattern, op, offset)
  case op
  when "partition" then p string_fields(text.partition(pattern))
  when "rpartition" then p string_fields(text.rpartition(pattern))
  when "index" then p text.index(pattern, offset)
  when "rindex" then p text.rindex(pattern, offset)
  end
end

def charset_probe(text, charset, replacement, op)
  case op
  when "tr" then p string_value(text.tr(charset, replacement))
  when "tr_s" then p string_value(text.tr_s(charset, replacement))
  when "delete" then p string_value(text.delete(charset))
  when "count" then p text.count(charset)
  when "squeeze" then p string_value(text.squeeze(charset))
  end
end

def trim_probe(text, arg, op)
  case op
  when "chomp" then p string_value(text.chomp(arg))
  when "chop" then p string_value(text.chop)
  when "strip" then p string_value(text.strip)
  when "lstrip" then p string_value(text.lstrip)
  when "rstrip" then p string_value(text.rstrip)
  when "delete_prefix" then p string_value(text.delete_prefix(arg))
  when "delete_suffix" then p string_value(text.delete_suffix(arg))
  when "start_with?" then p text.start_with?(arg)
  when "end_with?" then p text.end_with?(arg)
  when "include?" then p text.include?(arg)
  end
end

def sub_probe(text, pattern, replacement, op, index)
  case op
  when "sub" then p string_value(text.sub(pattern, replacement))
  when "gsub" then p string_value(text.gsub(pattern, replacement))
  when "sub_hash" then p string_value(text.sub(pattern, { "a" => replacement, "b" => "_" }))
  when "gsub_hash" then p string_value(text.gsub(pattern, { "a" => replacement, "b" => "_" }))
  else
    match = text.match(pattern)
    if !match
      p nil
    else
      case op
      when "begin" then p match.begin(index)
      when "end" then p match.end(index)
      when "pre_match" then p string_value(match.pre_match)
      when "post_match" then p string_value(match.post_match)
      when "captures" then p string_fields(match.captures)
      when "values_at" then p match.values_at(0, 1, index, -1, 3)
      end
    end
  end
end

def pack_probe(text, format, op)
  if op == "numbers"
    numbers = text.split(",").map { |number| number.to_i }
    packed = numbers.pack(format)
  else
    packed = [text].pack(format)
  end
  p [string_value(packed), packed.unpack(format)]
end

def advanced_probe(text, source, op)
  if op == "escape"
    escaped = Regexp.escape(text)
    pattern = Regexp.new(escaped)
    match = text.match(pattern)
    p [string_value(escaped), match && match.to_s == text]
  else
    pattern = Regexp.new(source)
    match = text.match(pattern)
    p(match ? [match.begin(0), match.end(0), string_fields(match.captures)] : nil)
  end
end

def stdlib_probe(fields, kind, source, text)
  encoding = fields[3] == "bin" ? "ASCII-8BIT" : "UTF-8"
  text.force_encoding(encoding)
  op = fields[4]
  arg = [fields[5]].pack("H*").force_encoding(encoding)
  offset = fields[6].to_i
  case kind
  when "str_split"
    p string_fields(text.split(source.force_encoding(encoding), offset))
  when "str_part"
    if fields[7] == "regexp"
      partition_probe(text, Regexp.new(source), op, offset)
    else
      partition_probe(text, source.force_encoding(encoding), op, offset)
    end
  when "str_charset"
    charset_probe(text, source.force_encoding(encoding), arg, op)
  when "str_trim"
    trim_probe(text, source.force_encoding(encoding), op)
  when "sub_backref"
    sub_probe(text, Regexp.new(source), arg, op, offset)
  when "pack_unpack"
    pack_probe(text, source, op)
  when "re_advanced"
    advanced_probe(text, source, op)
  end
rescue StandardError => error
  p ["error", error.class.name]
end

STDOUT.sync = true
STDIN.each_line do |line|
  fields = line.chomp.split(":", -1)
  kind = fields[0]
  source = [fields[1]].pack("H*").force_encoding("UTF-8")
  text = [fields[2]].pack("H*")
  if fields.length > 3
    stdlib_probe(fields, kind, source, text)
    next
  end
  text.force_encoding("UTF-8") unless kind == "binary"
  if kind == "literal"
    copy = text.dup
    found = copy.slice!(source)
    p [text.gsub(source) { "_" }.bytes, text.sub(source) { "_" }.bytes, found, copy.bytes]
    next
  end
  pattern = Regexp.new(source)
  begin
    matches = text.scan(pattern)
    replaced = text.gsub(pattern) { |part| part }
  rescue Encoding::CompatibilityError
    puts "incompatible encoding"
    next
  end
  if kind == "clusters"
    p [matches, matches == text.grapheme_clusters, replaced == text]
  elsif kind == "binary"
    p [matches.map { |part| part.bytes }, replaced.bytes, replaced.encoding.name]
  else
    match = text.match(pattern)
    offsets = match ? [match.begin(0), match.end(0)] : []
    p [matches, offsets, text.split(pattern, -1), replaced == text, text.gsub(pattern, "_")]
  end
end
