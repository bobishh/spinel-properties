# targets: File::Stat#atime File::Stat#mtime File::Stat#ctime File::Stat#birthtime File::Stat#<=>
File.write("x", "abc")
a = Time.at(1000000000)
b = Time.at(1000000500)
File.utime(a, b, "x")
first = File.stat("x")
File.utime(b, a, "x")
second = File.stat("x")
p [:dates, first.atime.to_i, first.mtime.to_i, first.ctime.is_a?(Time)]
p [:compare, first <=> second, second <=> first, second <=> second, first <=> "x"]
begin
  p [:birth, first.birthtime == second.birthtime]
rescue NotImplementedError => e
  p [:birth, e.class]
end
