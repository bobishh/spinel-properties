# targets: Kernel#display Kernel.p Kernel.print Kernel.printf Kernel.putc Kernel.puts Kernel.warn
require "stringio"
out = StringIO.new
err = StringIO.new
saved_out = $stdout
saved_err = $stderr
begin
  $stdout = out
  $stderr = err
  result = Kernel.p(false, nil)
  Kernel.print("x", nil, 2)
  Kernel.printf(" %03d", 7)
  Kernel.putc("ABC")
  Kernel.puts(["z", nil])
  Kernel.warn("line", "terminated\n")
  "text".display(out)
ensure
  $stdout = saved_out
  $stderr = saved_err
end
p [:streams, result, out.string, err.string]
out.close
begin
  "x".display(out)
rescue IOError => e
  p [:closed, e.class]
end
