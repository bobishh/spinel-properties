# targets: Pathname#fnmatch Pathname#fnmatch? Pathname#sub Pathname#sub_ext
require "pathname"
[".hidden", "a/b.rb", "archive.tar.gz", "trailing."].each do |text|
  x = Pathname.new(text)
  p [:match, x.fnmatch("*"), x.fnmatch?("*", File::FNM_PATHNAME), x.fnmatch?("*.rb")]
  p [:sub, x.sub(/a/, "X"), x.sub_ext(".txt"), x.sub_ext(""), x]
end
