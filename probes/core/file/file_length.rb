# targets: File.size File.size? File.zero? File.identical?
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "broken", "missing"].each do |path|
  p [path, File.size?(path), File.zero?(path)]
  begin
    p [:size, File.size(path)]
  rescue Errno::ENOENT => e
    p [:size, e.class]
  end
end
File.link("full", "twin")
["full", "empty", "twin", "broken", "missing"].each do |path|
  p [path, File.identical?("full", path)]
end
