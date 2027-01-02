def group_cycle(xs, reps, stop)
  seen = []
  answer = xs.cycle(reps) do |x|
    break :stopped if seen.size == stop
    seen << x
  end
  [answer, seen]
end

def run_request(f)
  xs = f[1].split(",").map(&:to_i)
  k = f[2].to_i
  case f[0]
  when "col_chunks"
    seen = []
    groups = xs.each.chunk_while { |a, b| seen << [a, b]; b - a <= k }
    [groups.to_a, seen]
  when "col_after" then xs.each.slice_after { |x| x >= k }.to_a
  when "col_chunk_key"
    xs.each.chunk do |x|
      if x == k
        :_alone
      elsif x != k + 1
        x % 2
      end
    end.to_a
  when "col_cycle" then group_cycle(xs, k, f[3].to_i)
  when "col_choose"
    choices = xs.combination(k)
    [choices.size, choices.to_a]
  when "col_permute"
    orders = xs.permutation(k)
    [orders.size, orders.to_a]
  when "col_multi"
    multisets = xs.repeated_combination(k)
    [multisets.size, multisets.to_a]
  when "col_power"
    words = xs.repeated_permutation(k)
    [words.size, words.to_a]
  end
end
