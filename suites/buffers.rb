require "stringio"

def trace(family, op, a, b, k)
  log = []
  case family
  when "concat_trace"
    items = [a, b]
    items.freeze if op == "frozen"
    result = begin
      if op == "self"
        items.concat(items, items)
      else
        items.concat((log << :first; [k]), (log << items.size; items.dup))
      end
      :ok
    rescue FrozenError
      :frozen
    end
    [result, items, log]
  when "encode_choice"
    text = a.to_s + (op == "valid" || op == "undefined" ? "é" : "\xFF")
    begin
      output = case op
               when "replace" then text.encode("US-ASCII", invalid: :replace, replace: "?")
               when "valid" then text.encode("US-ASCII", undef: :replace, replace: "?")
               else text.encode("US-ASCII")
               end
      [output.encoding.name, output.bytes]
    rescue StandardError => e
      [e.class.name.to_sym, text.bytes]
    end
  when "match_snapshot"
    text = +"é#{a}:#{b}"
    m = /(-?\d+):/.match(text)
    case op
    when "replace" then text.replace("new")
    when "clear" then text.clear
    when "append" then text << "x"
    end
    [m[1], m.string.bytes, m.string.frozen?, m.offset(1), text.bytes]
  when "duplex_io"
    buffer = +"ab#{a}"
    io = StringIO.new(buffer, "r+")
    io.pos = k
    result = begin
      case op
      when "read" then io.read(2)
      when "zero" then io.read(0)
      when "write" then io.write(b.to_s)
      when "closed" then io.close_write; io.write(b.to_s)
      end
    rescue IOError
      :closed
    end
    [result, buffer.bytes, io.pos, io.closed_write?]
  when "find_window"
    xs = case op
         when "prefix" then [0, a, 1]
         when "suffix" then [1, 0, b]
         else [0, a, 0, b]
         end
    case xs
    in [*, 0, x, *] if (log << x; op != "guard" || x > 0) then [x, log]
    else [:miss, log]
    end
  end
end
