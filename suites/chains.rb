def escape_chain(op, text)
  op == "quote" ? Regexp.quote(text) : Regexp.escape(text)
end

def scrub_origin(op, s, byte)
  case op
  when "setbyte", "checked_setbyte"
    # The wire decoder uses pack. Check first to isolate the effect of mutation.
    s.valid_encoding? if op == "checked_setbyte"
    s.setbyte(0, byte)
  when "join" then s = [s].join
  when "copy" then s = s.dup
  when "checked" then s.valid_encoding?
  end
  result = begin
    encoded_result(s.scrub(byte))
  rescue StandardError => error
    error.class.name.to_sym
  end
  [result, s.bytes]
end

def run_request(f)
  op = f[1]
  if f[0] == "mixed_bound"
    x = f[2].to_i
    bound = f[3].to_i
    return op == "upper" ? x.clamp(0.0..bound) : x.clamp(bound..1.0e18)
  end
  s = decode_string(f[2])
  case f[0]
  when "escape_pipeline"
    mapped = s.tr("^" + decode_string(f[3]), decode_string(f[4]))
    escaped = escape_chain(op, mapped)
    [encoded_result(escaped), encoded_result(mapped), mapped.ascii_only?]
  when "escaped_scan"
    escape_chain(op, s) unless op == "unchecked"
    encoded_result(s.scrub(decode_string(f[3])))
  when "scrub_origin" then scrub_origin(op, s, f[3].to_i)
  when "scrub_ascii"
    s.force_encoding("US-ASCII")
    log = []
    result = case op
             when "default" then s.scrub
             when "explicit" then s.scrub("?")
             when "block" then s.scrub { |bad| log << bad.bytes; "!" }
             end
    [encoded_result(result), log, encoded_result(s)]
  when "pack_target"
    buffer = decode_string(f[3])
    result = [s].pack(op, buffer: buffer)
    [result.equal?(buffer), encoded_result(buffer)]
  end
end
