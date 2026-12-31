def check(f)
  log = []
  p(f&.pos = (log << :pos; 2.5))
  p(f&.lineno = (log << :line; 3.5))
  p [log, f&.pos, f&.lineno]
end
path = File.file?(__FILE__) ? __FILE__ : File.basename(__FILE__)
File.open(path, "r") { |f| check(f) }
check(nil)
