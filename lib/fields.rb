# frozen_string_literal: true
require "set"

# One colon-separated request per line. Values use a comma-separated prefix
# encoding so embedded NUL, newline and invalid UTF-8 never enter the framing.
def decode_string(token)
  encoding = token[0] == "b" ? "ASCII-8BIT" : "UTF-8"
  [token[1..-1]].pack("H*").force_encoding(encoding)
end

def tagged(token)
  s = decode_string(token)
  token[0] == "a" ? s.force_encoding("US-ASCII") : s
end

def decode_tree(tokens)
  token = tokens.shift
  case token[0]
  when "a"
    values = []
    token[1..-1].to_i.times { values << decode_tree(tokens) }
    values
  when "h"
    values = {}
    token[1..-1].to_i.times do
      key = decode_tree(tokens)
      values[key] = decode_tree(tokens)
    end
    values
  else decode_value(token)
  end
end

def value_field(field)
  decode_tree(field.split(","))
end

def decode_value(token)
  case token[0]
  when "i" then token[1..-1].to_i
  when "f" then token[1..-1].to_f
  when "n" then nil
  when "s" then token[1..-1].to_sym
  else decode_string(token)
  end
end

def decode_list(field)
  field.split(",").map { |token| decode_value(token) }
end

def string_value(value)
  encoding = value.encoding.name
  encoding = "UTF-8" if encoding == "US-ASCII"  # legacy encoding fold
  ["string", value.bytes, encoding]
end

def result_value(value)
  case value
  when String then string_value(value)
  when Array then value.map { |item| result_value(item) }
  when Hash then ["hash", value.map { |key, item| [result_value(key), result_value(item)] }]
  when Set then ["set", value.to_a.map { |item| result_value(item) }.sort_by { |item| item.inspect }]
  when Time then ["time", value.to_i, value.nsec, value.utc?, value.utc_offset]
  when Float then ["float", [value].pack("G").bytes]
  else value
  end
end

def encoded_result(result)
  # Keep the label separate from the normalized String representation.
  [result.bytes, result.encoding.name.to_sym, result.valid_encoding?]
end
