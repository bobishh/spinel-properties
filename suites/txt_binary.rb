def run_request(f)
  op = f[1]
  case f[0]
  when "unpack_offset"
    data = decode_string(f[2])
    offset = f[3].to_i
    [data.unpack1(op, offset: offset), data.unpack(op, offset: offset)]
  when "unpack_yield"
    data = decode_string(f[2])
    log = []
    result = begin
      data.unpack(op) { |v| log << v }
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, log]
  when "pack_cursor"
    buffer = decode_string(f[2])
    status = begin
      [f[3].to_i].pack(op, buffer: buffer).equal?(buffer)
    rescue StandardError => e
      e.class.name.to_sym
    end
    [status, encoded_result(buffer)]
  when "pack_bits"
    data = [f[2]].pack(op + f[3])
    [encoded_result(data), data.unpack1(op + "*")]
  when "pack_integer"
    data = [f[2].to_i, f[3].to_i].pack(op + "*")
    [encoded_result(data), data.unpack(op + "*")]
  when "pack_ber"
    data = [op.to_i, f[2].to_i].pack("w*")
    [data.bytes, data.unpack("w*"), data.byteslice(0, data.bytesize - 1).unpack("w*")]
  when "unpack_utf"
    data = decode_string(f[2]).b + decode_string(op)
    first = begin
      data.unpack1("U")
    rescue StandardError => e
      e.class.name.to_sym
    end
    all = begin
      data.unpack("U*")
    rescue StandardError => e
      e.class.name.to_sym
    end
    [first, all]
  end
end
