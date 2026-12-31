def deferred_hash(h, op, edit, value, n)
  e = case op
      when "slice" then h.each_slice(n)
      when "cons" then h.each_cons(n)
      when "reverse" then h.reverse_each
      when "entry" then h.each_entry
      when "select" then h.select
      when "filter" then h.filter
      when "reject" then h.reject
      end
  case edit
  when "write" then h[1] = value
  when "insert" then h[2] = value
  when "delete" then h.delete(1)
  when "clear" then h.clear
  end
  size = e.size
  result = case op
           when "select", "filter", "reject" then e.each { |k, v| v.odd? }
           else e.to_a
           end
  [size, result, h]
rescue StandardError => error
  [error.class.name.to_sym, h]
end

# No else keeps the stored Enumerator nullable at the walk site.
def boxed_array(a, op, edit, value)
  e = case op
      when "each" then a.each
      when "map" then a.map
      when "indexed" then a.each_with_index
      end
  first = e.peek
  result = e.map do |v, i|
    a[1] = value if edit == "write"
    a.pop if edit == "delete"
    [v, i]
  end
  [first, result, e.next, a]
rescue StandardError => error
  [error.class.name.to_sym, a]
end

def boxed_hash(h, op, value)
  seen = []
  stage = :build
  e = h.each_with_index(value)
  stage = op.to_sym
  answer = case op
           when "hash_size" then e.size
           when "hash_next" then e.next
           when "hash_each" then e.each { |pair, i| seen << [pair, i] }
           end
  [stage, answer, seen, h]
rescue StandardError => error
  [stage, error.class.name.to_sym, seen, h]
end

def transform_arity(op, index, key, value, argc)
  h = [nil, {key => value}][index]
  log = []
  answer = begin
    case op
    when "keys"
      case argc
      when 0 then h.transform_keys { |k| k + 1 }
      when 1 then h.transform_keys((log << :one; {key => value})) { |k| k + 1 }
      when 2 then h.transform_keys((log << :one; {key => value}), (log << :two; value)) { |k| k + 1 }
      end
    when "keys_bang"
      case argc
      when 0 then h.transform_keys! { |k| k + 1 }
      when 1 then h.transform_keys!((log << :one; {key => value})) { |k| k + 1 }
      when 2 then h.transform_keys!((log << :one; {key => value}), (log << :two; value)) { |k| k + 1 }
      end
    when "values"
      case argc
      when 0 then h.transform_values { |v| v + 1 }
      when 1 then h.transform_values((log << :one; value)) { |v| v + 1 }
      when 2 then h.transform_values((log << :one; value), (log << :two; key)) { |v| v + 1 }
      end
    when "values_bang"
      case argc
      when 0 then h.transform_values! { |v| v + 1 }
      when 1 then h.transform_values!((log << :one; value)) { |v| v + 1 }
      when 2 then h.transform_values!((log << :one; value), (log << :two; key)) { |v| v + 1 }
      end
    end
  rescue NoMethodError => error
    [error.name, error.args, error.receiver.nil?]
  rescue StandardError => error
    error.class.name.to_sym
  end
  [answer, log, h]
end

def run_request(f)
  op = f[1]
  if f[0] == "transform_arity"
    return transform_arity(op, f[2] == "nil" ? 0 : 1, f[3].to_i, f[4].to_i, f[5].to_i)
  end
  data = f[2].split(",").map(&:to_i)
  value = f[4].to_i
  if f[0] == "deferred_hash"
    deferred_hash({0 => data[0], 1 => data[1]}, op, f[3], value, f[5].to_i)
  elsif op.start_with?("hash_")
    boxed_hash({0 => data[0], 1 => data[1]}, op, value)
  else
    boxed_array(data, op, f[3], value)
  end
end
