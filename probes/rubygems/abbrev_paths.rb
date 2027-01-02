# targets: Gem::PathSupport#home Gem::PathSupport#path Gem::PathSupport#spec_cache_dir
require "rubygems"
["", "a", ["a", "b", "a"].join(File::PATH_SEPARATOR)].each do |paths|
  support = Gem::PathSupport.new("GEM_HOME" => "a", "GEM_PATH" => paths, "GEM_SPEC_CACHE" => "cache")
  p [:paths, support.home, support.path, support.spec_cache_dir]
end
