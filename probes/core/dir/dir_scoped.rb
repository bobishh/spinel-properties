# targets: Dir.chdir Dir#chdir
Dir.mkdir("box")
File.write("box/x", "")
base = Dir.pwd
p [:block, Dir.chdir("box") { File.exist?("x") }, Dir.pwd == base]
Dir.open("box") do |d|
  begin
    d.chdir do
      p [:inside, File.exist?("x")]
      raise "exit"
    end
  rescue RuntimeError => e
    p [:restored, Dir.pwd == base, e.message]
  end
end
