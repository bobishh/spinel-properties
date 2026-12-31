def emit_pair(value)
  yield false, value
  yield false
end

def trace(family, op, a, b, k)
  log = []
  case family
  when "block_default"
    value = case op
            when "bool" then false
            when "number" then a
            when "nil" then nil
            end
    emit_pair(value) { |_, x = nil| log << x }
    log
  when "boolean_order"
    flag = k.odd?
    items = [flag, a == b ? flag : !flag]
    begin
      case op
      when "sort" then items.sort
      when "max" then [items.max]
      when "minmax" then items.minmax
      end
    rescue ArgumentError
      [:unordered]
    end
  when "indexed_rest"
    receiver = [[a, b].each, :other][ARGV.size]
    case op
    when "offset" then receiver.with_index(k) { |*args| log << args }
    when "plain" then receiver.with_index { |*args| log << args }
    when "each" then receiver.each_with_index { |*args| log << args }
    end
    log
  when "search_rest"
    receiver = [(a..(a + k)), :other][ARGV.size]
    found = receiver.bsearch do |*args|
      log << args
      break :limit if log.size > 16
      op == "upper" ? args[0] : args[0] >= b
    end
    [found, log]
  when "line_limits"
    File.open(__FILE__, "r") do |file|
      size = k + 1
      line = case op
             when "nil_limit" then file.readline(size, nil)
             when "separator" then file.readline(nil, size)
             when "limit" then file.readline(size)
             end
      [line.bytes, file.pos]
    end
  end
end
