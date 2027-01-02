# targets: Dir.open
Dir.mkdir("d")
File.write("d/a", "")
saved = nil
begin
  Dir.open("d") do |d|
    saved = d
    p [:inside, d.children]
    raise "unwind"
  end
rescue RuntimeError => e
  p [:error, e.message]
end
begin
  saved.read
rescue IOError => e
  p [:after, e.class]
end
