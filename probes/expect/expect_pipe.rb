# targets: IO#expect
require "expect"

reader, writer = IO.pipe
writer.write("item=12, next.")
writer.close
p [:match, reader.expect(/item=(\d+),/, 0)]
value = reader.expect("next.", 0) { |result| p [:yielded, result] }
p [:block, value, :eof, reader.expect("end", 0)]
reader.close
