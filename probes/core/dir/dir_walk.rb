# targets: Dir.children Dir.foreach Dir.each_child Dir.entries
Dir.mkdir("box")
p [:empty, Dir.children("box"), Dir.entries("box").sort]
["z", ".dot", "a"].each { |f| File.write("box/" + f, "") }
all = []
kids = []
Dir.foreach("box") { |f| all << f }
Dir.each_child("box") { |f| kids << f }
p [:all, all.sort, Dir.entries("box").sort]
p [:children, kids.sort, Dir.children("box").sort]
begin
  Dir.foreach("absent") { |f| p f }
rescue Errno::ENOENT => e
  p [:missing, e.class]
end
