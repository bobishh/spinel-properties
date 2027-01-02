def run_request(fields)
  kind = fields[0]
  if kind == "frozen_tags"
    frozen = tagged(fields[1]).freeze
    frozen << tagged(fields[2])
    return :unexpected_write
  end

  prefix = decode_string(fields[1])
  s = [decode_string(fields[2])].pack(fields[3], buffer: prefix)
  case kind
  when "packed_scrub" then s.scrub.bytes
  when "packed_join" then ["x", s].join.encoding.name.to_sym
  when "packed_match" then /x/.match?(s)
  when "packed_strip" then s.strip.bytes
  end
end
