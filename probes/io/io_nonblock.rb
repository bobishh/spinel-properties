# targets: IO#nonblock IO#nonblock? IO#nonblock=
require "io/nonblock"
IO.pipe do |r, w|
  r.nonblock = false
  p [:before, r.nonblock?]
  begin
    r.nonblock(true) do
      p [:during, r.nonblock?]
      raise "exit"
    end
  rescue RuntimeError => e
    p [:restore, e.message, r.nonblock?]
  end
end
