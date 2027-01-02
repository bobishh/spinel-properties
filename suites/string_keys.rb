# Compare hash relations within each process. Raw hashes depend on its seed.
def packed_key(op, prefix, data, format)
  text = [data].pack(format, buffer: prefix)
  text.setbyte(0, 255) if op == "edited" && !text.empty?
  other = case op
          when "binary", "edited" then text.b
          when "utf8" then text.dup.force_encoding("UTF-8")
          else text.dup
          end
  [text == other, text.eql?(other), other.eql?(text), text.hash == other.hash,
   {text => 1}.key?(other), {other => 1}.key?(text)]
end

# Keep the receiver after a failed conversion or an incompatible append.
def append_observation(op, receiver, arg)
  result = begin
    value = case op
            when "append" then receiver << arg
            when "concat" then receiver.concat(arg)
            when "multi" then receiver.concat("x", arg)
            when "plus" then receiver + arg
            end
    [value.equal?(receiver), encoded_result(value)]
  rescue StandardError => error
    error.class.name.to_sym
  end
  [result, encoded_result(receiver)]
end

def run_request(f)
  case f[0]
  when "packed_key" then packed_key(f[1], decode_string(f[2]), decode_string(f[3]), f[4])
  when "mutable_tags" then append_observation(f[1], tagged(f[2]), tagged(f[3]))
  when "ascii_codepoint"
    receiver = decode_string(f[2]).force_encoding("US-ASCII")
    op = f[1]
    if op == "checked_append" || op == "checked_concat"
      receiver.valid_encoding?
      op = op == "checked_append" ? "append" : "concat"
    end
    append_observation(op, receiver, f[3].to_i)
  end
end
