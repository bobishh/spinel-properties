STDOUT.sync = true
STDIN.each_line do |line|
  begin
    result = run_request(line.chomp.split(":", -1))
    puts "value:" + result_value(result).inspect
  rescue StandardError, NotImplementedError => error
    puts "error:" + error.class.name
  end
end
