def enc_state(s)
  [encoded_result(s), s.ascii_only?]
end

def run_request(f)
  op = f[1]
  case f[0]
  when "encoding_pair"
    left = tagged(op)
    right = tagged(f[2])
    [Encoding.compatible?(left, right)&.name&.to_sym,
     Encoding.compatible?(right, left)&.name&.to_sym]
  when "encoding_alias"
    enc = Encoding.find(op)
    [enc.name.to_sym, enc.names.include?(enc.name), enc.ascii_compatible?,
     enc.dummy?, Encoding.find(enc.name).equal?(enc)]
  when "encoding_copy"
    text = tagged(f[2])
    result = begin
      converted = case op
                  when "copy" then text.encode(f[3])
                  when "inplace" then text.encode!(f[3])
                  else text.encode!(f[3], invalid: :replace, undef: :replace, replace: "!")
                  end
      [converted.equal?(text), enc_state(converted)]
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, enc_state(text)]
  when "encoding_retag"
    text = tagged(f[2])
    first = enc_state(text.force_encoding(op))
    [first, enc_state(text.force_encoding(f[3]))]
  when "encoding_new"
    text = tagged(f[2]).freeze
    copy = String.new(text, encoding: op)
    copy << "x"
    [enc_state(copy), enc_state(text), copy.frozen?]
  when "encoding_bytes"
    text = tagged(f[2])
    bytes = text.b
    part = bytes.byteslice(op.to_i, f[3].to_i)
    bytes << "!"
    [part && enc_state(part), enc_state(bytes), enc_state(text)]
  when "encoding_ord"
    text = tagged(op)
    cp = text.ord
    [cp, enc_state(cp.chr(text.encoding))]
  end
end
