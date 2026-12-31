require "stringio"

def rational_ops(op, a, b, c, d)
  x = Rational(a, b)
  y = Rational(c, d)
  value = case op
          when "add" then x + y
          when "sub" then x - y
          when "mul" then x * y
          when "div" then x / y
          end
  [value.numerator, value.denominator]
end

def complex_parts(op, a, b, c, d)
  x = Complex(a, b)
  y = Complex(c, d)
  value = case op
          when "add" then x + y
          when "sub" then x - y
          when "mul" then x * y
          when "div" then x / y
          end
  [value.real, value.imaginary]
end

def stream_offset(op, data, pos, count)
  io = StringIO.new(data)
  io.pos = pos
  case op
  when "read"
    part = io.read(count)
    [part && part.bytes, io.pos]
  when "seek"
    r = io.seek(-count, IO::SEEK_CUR)
    [r, io.pos, io.eof?]
  when "bytes"
    [io.getbyte, io.pos, io.eof?]
  end
end

def run_request(f)
  op = f[1]
  a = f[2].to_i
  b = f[3].to_i
  case f[0]
  when "rational_ops" then rational_ops(op, a, b, f[4].to_i, f[5].to_i)
  when "complex_parts" then complex_parts(op, a, b, f[4].to_i, f[5].to_i)
  when "integer_division"
    case op
    when "divmod" then a.divmod(b)
    when "remainder" then a.remainder(b)
    when "modulo" then a.modulo(b)
    end
  when "float_relation"
    case op
    when "compare" then a <=> b.to_f
    when "reverse" then b.to_f <=> a
    when "equal" then a == b.to_f
    when "lt" then a < b.to_f
    end
  when "calendar"
    t = Time.at(a).getlocal(b)
    case op
    when "offset" then [t.year, t.month, t.day, t.hour, t.utc_offset]
    when "utc" then t.getutc
    when "seconds" then [t.to_i, t.min, t.sec, t.yday, t.wday]
    end
  when "stream_offset"
    stream_offset(op, decode_string(f[2]), b, f[4].to_i)
  end
end
