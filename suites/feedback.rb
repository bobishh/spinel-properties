def run_request(fields)
  a = fields[1].to_i
  b = fields[2].to_i
  log = []
  stream = Enumerator.new { |y| log << y.yield(a) }
  stream.each_entry { |v| log << v; b }
  log
end
