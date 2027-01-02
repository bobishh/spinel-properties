# targets: Gem::Specification#build_extensions Gem::Specification#keep_only_files_and_directories Gem::Specification.each_spec Gem::Specification.each_gemspec Gem.platforms= Gem.activated_gem_paths
require "rubygems"
k = Gem::Specification
s = k.new("fixture","1")
p [:empty, s.extensions, s.build_extensions, s.keep_only_files_and_directories, s.files]
paths = []
k.each_spec([]) { |x| paths << x.full_name }
k.each_gemspec([]) { |x| paths << x }
p [:dirs, paths, Gem.activated_gem_paths.is_a?(Integer)]
saved = Gem.platforms
begin
  Gem.platforms = ["ruby"]
  p [:only, Gem.platforms]
ensure
  Gem.platforms = saved
end
