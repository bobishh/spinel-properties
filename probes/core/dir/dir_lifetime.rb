# targets: Dir.mkdir Dir.empty? Dir.exist? Dir.delete Dir.rmdir Dir.unlink Dir.pwd Dir.getwd
p [:initial, Dir.getwd == Dir.pwd, Dir.exist?("box")]
p [:create, Dir.mkdir("box"), Dir.empty?("box")]
begin
  Dir.mkdir("box")
rescue Errno::EEXIST => e
  p [:duplicate, e.class]
end
Dir.mkdir("box/sub")
p [:parent, Dir.empty?("box"), Dir.exist?("box/sub")]
begin
  Dir.rmdir("box")
rescue SystemCallError => e
  p [:nonempty, e.class]
end
p [:child, Dir.delete("box/sub"), Dir.empty?("box")]
p [:removed, Dir.rmdir("box"), Dir.exist?("box")]
Dir.mkdir("box")
p [:again, Dir.unlink("box"), Dir.exist?("box")]
