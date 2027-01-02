# targets: Pathname#children Pathname#each_child Pathname#each_entry Pathname#entries Pathname#glob Pathname.glob Pathname#opendir Pathname#mkdir Pathname#mkpath Pathname#rmdir Pathname#mountpoint? Pathname#find Pathname#rmtree
require "pathname"
root = Pathname.new("box")
p [:create, root.mkdir, root.mountpoint?, root.children]
deep = root / "child/nested"
deep.mkpath
deep.mkpath
(root / ".hidden").write("a")
(deep / "b.rb").write("b")
p [:list, root.entries.sort, root.children.sort, root.children(false).sort]
seen = []
root.each_child { |child| seen << child.to_s }
p [:children, seen.sort]
seen = []
root.each_entry { |entry| seen << entry.to_s }
p [:entries, seen.sort, root.opendir { |d| d.children.sort }]
seen = []
root.find { |x| seen << x.to_s }
p [:walk, seen.sort]
p [:glob, root.glob("**/*.rb"), Pathname.glob("box/**/no*")]
begin
  root.rmdir
rescue SystemCallError => e
  p [:nonempty, e.class]
end
deep.rmtree
p [:removed, deep.exist?, root.exist?]
