# targets: FileTest.size FileTest.size? FileTest.zero? FileTest.identical?
File.write("empty", "")
File.write("full", "xyz")
Dir.mkdir("folder")
File.symlink("missing", "broken")
["empty", "full", "broken", "missing"].each do |path|
  p [path, FileTest.size?(path), FileTest.zero?(path)]
  begin
    p [:size, FileTest.size(path)]
  rescue Errno::ENOENT => e
    p [:size, e.class]
  end
end
File.link("full", "twin")
["full", "empty", "twin", "broken", "missing"].each do |path|
  p [path, FileTest.identical?("full", path)]
end
