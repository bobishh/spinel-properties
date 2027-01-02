# targets: ERB#run
require "erb"
require "stringio"
saved = $stdout
out = StringIO.new
begin
  $stdout = out
  result = ERB.new("A<%%B <%= 2 + 3 %>").run
ensure
  $stdout = saved
end
p [:captured, result, out.string]
