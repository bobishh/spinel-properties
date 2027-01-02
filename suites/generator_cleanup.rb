def trace(family, op, a, b, k)
  log = []
  stream = Enumerator.new do |y|
    begin
      y << a
    rescue RuntimeError => error
      log << error.message
      y << b
    ensure
      log << :ensure
    end
    :done
  end
  result = stream.each do |n|
    log << n
    raise ArgumentError, "escape" if op == "escape"
    raise "one" if op == "repeat" || (op == "recover" && log.length == 1)
    n
  end
  [result, log]
rescue StandardError => error
  [error.class.name, error.message, log]
end
