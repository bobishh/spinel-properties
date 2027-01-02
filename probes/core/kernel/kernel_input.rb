# targets: Kernel.gets Kernel.readline Kernel.readlines
require "stringio"
saved = $stdin
begin
  $stdin = StringIO.new("a\n\nb\nlast")
  p [:lines, Kernel.gets(chomp: true), Kernel.readline, Kernel.readlines, Kernel.gets]
  begin
    Kernel.readline
  rescue EOFError => e
    p [:eof, e.class]
  end
ensure
  $stdin = saved
end
