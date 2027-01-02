# targets: Dir#children Dir#close Dir#each Dir#each_child Dir#inspect Dir#path Dir#to_path Dir#fileno
Dir.mkdir("d")
File.write("d/a", "")
File.write("d/.b", "")
d = Dir.new("d")
p [:opened, d.path, d.to_path, d.inspect, d.fileno.is_a?(Integer)]
p [:children, d.children.sort]
d.rewind
all = []
d.each { |x| all << x }
d.rewind
kids = []
d.each_child { |x| kids << x }
p [:entries, all.sort, kids.sort]
p [:close, d.close]
begin
  d.children
rescue IOError => e
  p [:closed, e.class]
end
