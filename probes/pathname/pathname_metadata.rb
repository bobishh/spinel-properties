# targets: Pathname#chown Pathname#lchown Pathname#lchmod
require "pathname"
path = Pathname.new("path_metadata")
path.write("data")
p [:unchanged, path.chown(nil, nil), path.lchown(-1, -1)]
p [:mode, path.lchmod(0600), path.stat.mode & 0777]
path.unlink
begin
  path.chown(nil, nil)
rescue Errno::ENOENT => e
  p [:absent, e.class]
end
