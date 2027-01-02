def run_request(f)
  op = f[1]
  s = decode_string(f[2]) + f[3] + "!"
  pattern = /(?<letter>[ab]+)(?<digits>[0-9]+)?(?<empty>)/
  m = pattern.match(s)
  first = op.to_i
  last = f[4].to_i
  [m[first..last], m.values_at(first, last, 0..2)]
end
