# Keep the integer in the actual receiver produced by failed comparison.
def wide_receiver(direction, text)
  start = text.to_i
  limit = Complex(3, 1)
  if direction == "upto"
    start.upto(limit).next
  else
    start.downto(limit).next
  end
rescue NoMethodError => error
  error.receiver
end

def run_request(f)
  z = wide_receiver(f[1], f[2])
  case f[0]
  when "wide_keys"
    other = wide_receiver(f[1], f[3])
    map = {z => 1, other => 2}
    [z == other, z.eql?(other), z <=> other, [z, other].uniq.length,
     map.length, map[z], map[other]]
  when "wide_parts"
    [z, z.real, z.rect, z + f[3].to_i, z.conj, z.abs]
  end
end
