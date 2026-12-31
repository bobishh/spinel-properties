def trial(k)
  h = [nil, {1 => 2}][k]
  log = []
  begin
    h.transform_values!((log << :arg; 7)) { |v| v }
  rescue NoMethodError => e
    p [e.name, e.args, e.receiver.nil?]
  rescue => e
    p e.class
  end
  p log
end
trial(ARGV.size)
trial(ARGV.size + 1)
