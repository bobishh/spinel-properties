# Edit the source after the first window. The unvisited pairs must still
# come from the live Hash, and the insertion guard must end with the walk.
def hash_windows(op, edit, width, key, base)
  h = {0 => base, 1 => base + 1, 2 => base + 2, 3 => base + 3}
  windows = op == "slice" ? h.each_slice(width) : h.each_cons(width)
  seen = []
  status = :done
  begin
    windows.each do |group|
      seen << group
      if seen.size == 1
        case edit
        when "delete" then h.delete(key)
        when "write", "insert" then h[key] = base + 10
        end
      end
    end
  rescue RuntimeError
    status = :locked
  end
  h[5] = base
  [seen, status, h.to_a]
end

# A short circuit should unwind the generator and run its ensure.
# Stop 3 is the control path that runs to completion.
def generator_exit(op, stop, base)
  log = []
  e = Enumerator.new do |y|
    begin
      log << y.yield(base)
      log << y.yield(base + 1)
      log << y.yield(base + 2)
    ensure
      log << :closed
    end
  end
  answer = case op
           when "find" then e.find { |v| v == base + stop }
           when "any" then e.any? { |v| v == base + stop }
           when "map"
             e.map do |v|
               break :stopped if v == base + stop
               v + 1
             end
           end
  [answer, log]
end

# A rest parameter distinguishes one Array from two yielded arguments.
def indexed_unpack(source, op, a, b)
  e = source == "array" ? [a, b].each_with_index : {0 => a, 1 => b}.each_with_index
  seen = []
  case op
  when "each" then e.each { |*args| seen << args }
  when "map" then e.map { |*args| seen << args }
  when "next" then 2.times { seen << e.next_values }
  end
  seen
end

def hash_count_item(op, a, b)
  h = {0 => a, 1 => b}
  case op
  when "hit" then h.count([0, a])
  when "miss" then h.count([1, b + 1])
  when "scalar" then h.count(a)
  end
end

def run_request(f)
  case f[0]
  when "hash_windows" then hash_windows(f[1], f[2], f[3].to_i, f[4].to_i, f[5].to_i)
  when "generator_exit" then generator_exit(f[1], f[2].to_i, f[3].to_i)
  when "indexed_unpack" then indexed_unpack(f[1], f[2], f[3].to_i, f[4].to_i)
  when "hash_count_item" then hash_count_item(f[1], f[2].to_i, f[3].to_i)
  end
end
