require "strscan"
require "stringio"

def wide_bits(fields)
  x = fields[1].to_i
  wide = (1 << 100) + fields[2].to_i
  mask = fields[4] == "minus" ? -wide : wide
  bit = case fields[3]
        when "negative" then x[-wide]
        when "positive" then x[wide]
        else x[wide - (1 << 100)]
        end
  [x.allbits?(mask), x.anybits?(mask), x.nobits?(mask), bit]
end

def float_clamp(fields)
  x = fields[2].to_i
  lo = fields[3].to_f
  hi = fields[4].to_f
  bounds = fields[5] == "exclusive" ? (lo...hi) : (lo..hi)
  fields[1] == "integer" ? x.clamp(bounds) : x.to_f.clamp(bounds)
end

def complex_coerce(fields)
  x = fields[1].to_i
  re = fields[2].to_i
  im = fields[3].to_i
  if fields[4] == "integer"
    x.coerce(Complex(re, im))
  else
    x.coerce(Complex(re, im.to_f))
  end
end

def scanner_edit(fields)
  source = decode_string(fields[1])
  scanner = StringScanner.new(source)
  scanner.pos = fields[3].to_i
  before = scanner.charpos
  source.replace(decode_string(fields[2]))
  [before, scanner.charpos, scanner.pos]
end

def pread_buffer(fields)
  io = StringIO.new(decode_string(fields[1]))
  buffer = decode_string(fields[2])
  result = io.pread(fields[3].to_i, fields[4].to_i, buffer)
  [result.equal?(buffer), buffer.bytes, buffer.encoding.name.to_sym, io.pos]
end

def run_request(fields)
  case fields[0]
  when "wide_bits" then wide_bits(fields)
  when "float_clamp" then float_clamp(fields)
  when "complex_coerce" then complex_coerce(fields)
  when "scanner_edit" then scanner_edit(fields)
  when "pread_buffer" then pread_buffer(fields)
  end
end
