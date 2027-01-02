# targets: String#ext String#pathmap
require "rake"
["file", "lib/name.rb", "a.b.c", ".hidden", ""].each do |path|
  p [:extension, path, path.ext("txt"), path.ext, path.pathmap("%d/%n.svg")]
end
