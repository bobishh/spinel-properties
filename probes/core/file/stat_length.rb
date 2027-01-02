# targets: File::Stat#size File::Stat#size? File::Stat#zero?
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full"].each do |path|
  s = File.stat(path)
  p [path, s.size?, s.zero?]
  begin
    p [:size, s.size]
  rescue Errno::ENOENT => e
    p [:size, e.class]
  end
end
