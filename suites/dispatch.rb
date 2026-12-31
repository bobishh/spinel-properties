def slice_length(op, text, i, n)
  boxed = [text, 1][op == "number" ? 1 : 0]
  index = [i, [i]][op == "bad_index" ? 1 : 0]
  result = begin
    case op
    when "float" then boxed.slice!(index, n + 0.5)
    when "integer" then boxed.slice!(index, n)
    when "nil" then boxed.slice!(index, nil)
    else boxed.slice!(index, [n]) { 1 }
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [result, encoded_result(text)]
end

def pop_flag(op, count, values)
  queue = Queue.new
  values.each { |v| queue.push(v) }
  receiver = [queue, values][op == "queue" || op == "queue_shift" ? 0 : 1]
  result = begin
    if op == "queue" || op == "array"
      receiver.pop(count)
    else
      receiver.shift(count)
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [result, receiver.size]
end

def io_assignment(op, kind, n)
  value = case kind
          when "integer" then n
          when "float" then n + 0.5
          else nil
          end
  File.open(__FILE__, "r") do |io|
    stream = [io, :other][op.start_with?("boxed") ? 0 : 1]
    assigned = case op
               when "pos" then (io.pos = value)
               when "lineno" then (io.lineno = value)
               when "boxed_pos" then (stream.pos = value)
               when "boxed_lineno" then (stream.lineno = value)
               end
    [assigned, io.pos, io.lineno]
  end
end

#: (Hash[String, Integer]?) -> Hash[String, Integer]?
def optional_names_for_fetch(x) = x

def fetch_binding(op, value)
  h = optional_names_for_fetch(op == "nil" ? nil : {"a" => value})
  key = nil
  log = []
  result = case op
           when "present" then h.fetch("a") { |*args| log << args; args[0] }
           when "ordinary" then h.fetch(key) { |k| log << k; k }
           else h.fetch(key) { |*args| log << args; args[0] }
           end
  [result, log, h]
end

def enum_method(op, values)
  name = +"each"
  arg = case op
        when "symbol" then :each
        when "invalid" then 42
        else name
        end
  walker = op == "enum_for" ? values.each.enum_for(arg) : values.each.to_enum(arg)
  name.replace("missing") if op == "mutate"
  walker.to_a
end

def fill_length(op, values, start, n, item)
  error = begin
    case op
    when "integer" then values.fill(item, start, n)
    when "float" then values.fill(item, start, n + 0.5)
    when "complex" then values.fill(item, start, Complex(n, 1))
    when "nil" then values.fill(item, start, nil)
    when "boxed" then values.fill(item, start, [n, :invalid][n < 0 ? 1 : 0])
    end
    :ok
  rescue StandardError => e
    e.class.name.to_sym
  end
  [error, values]
end

def transform_count(op, missing, key, value)
  h = missing ? nil : {key => value}
  log = []
  answer = begin
    case op
    when "keys" then h.transform_keys!((log << :one; {}), (log << :two; value)) { |k| k }
    when "values" then h.transform_values!((log << :one; value)) { |v| v }
    when "valid_keys" then h.transform_keys! { |k| k + 1 }
    when "valid_values" then h.transform_values! { |v| v + 1 }
    end
    :ok
  rescue StandardError => e
    e.class.name.to_sym
  end
  [answer, log, h]
end

def call_arity(op, index, a, b)
  receiver = [+"abc", a][index]
  other = [+"ab", {a => b}][index]
  log = []
  result = begin
    case op
    when "raise" then receiver.<<((log << :first; a), (log << :second; raise "argument"; b))
    when "append" then receiver.<<((log << :first; a), (log << :second; b)) { 1 }
    when "count" then other.count((log << :first; a), (log << :second; b))
    end
  rescue StandardError => e
    e.class.name.to_sym
  end
  [result, log]
end

def run_request(f)
  case f[0]
  when "slice_length" then slice_length(f[1], decode_string(f[2]), f[3].to_i, f[4].to_i)
  when "pop_flag" then pop_flag(f[1], f[2].to_i, f[3].split(",").map(&:to_i))
  when "io_assignment" then io_assignment(f[1], f[2], f[3].to_i)
  when "fetch_binding" then fetch_binding(f[1], f[2].to_i)
  when "enum_method" then enum_method(f[1], f[2].split(",").map(&:to_i))
  when "fill_length" then fill_length(f[1], f[2].split(",").map(&:to_i), f[3].to_i, f[4].to_i, f[5].to_i)
  when "transform_count" then transform_count(f[1], f[2] == "nil", f[3].to_i, f[4].to_i)
  when "call_arity" then call_arity(f[1], f[2].to_i, f[3].to_i, f[4].to_i)
  end
end
