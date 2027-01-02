# targets: File#size File#truncate File.truncate File#lstat
File.write("data", "abc")
File.symlink("data", "link")
File.open("link", "r+b") do |f|
  p [:initial, f.size, f.lstat.ftype]
  p [:shrink, f.truncate(1), f.size]
  p [:extend, File.truncate("data", 4), f.size, f.read.bytes]
  begin
    f.truncate(-1)
  rescue SystemCallError => e
    p [:negative, e.class, f.size]
  end
  p [:empty, File.truncate("data", 0), f.size]
end
