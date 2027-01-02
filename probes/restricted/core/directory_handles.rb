# targets: Dir.for_fd Dir.fchdir
original = Dir.pwd
Dir.mkdir("owned")
File.write("owned/item", "")
# Transfer ownership of a fresh descriptor to the Dir.
folder = Dir.for_fd(IO.sysopen("owned", File::RDONLY))
begin
  p [:entries, folder.children, folder.path]
  result = Dir.fchdir(folder.fileno) { File.file?("item") }
  p [:block, result, Dir.pwd == original]
ensure
  folder.close
end
begin
  Dir.fchdir(-1)
rescue Errno::EBADF => e
  p [:invalid, e.class, Dir.pwd == original]
end
