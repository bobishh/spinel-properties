# targets: Pathname#each_filename Pathname#ascend Pathname#descend Pathname#+ Pathname#/ Pathname#join Pathname#relative_path_from
require "pathname"
["", "a/b/", "a//b/.", "/x/y"].each do |text|
  x = Pathname.new(text)
  parts = []
  x.each_filename { |name| parts << name }
  up = []
  x.ascend { |item| up << item.to_s }
  down = []
  x.descend { |item| down << item.to_s }
  p [:walk, text, parts, up, down]
  p [:join, x + "../z", x / "./c", x.join("b", "/root", "sub")]
end
base = Pathname.new("a/b")
["a/b", "c", "/c"].each do |text|
  begin
    p [:relative, Pathname.new(text).relative_path_from(base)]
  rescue ArgumentError => e
    p [:mixed, e.class]
  end
end
