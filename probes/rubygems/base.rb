# targets: Gem::BasicSpecification#gem_dir Gem::BasicSpecification#extensions_dir
require "rubygems"
class LocalGem < Gem::BasicSpecification
 def base_dir = Dir.pwd
 def gems_dir = File.join(base_dir,"gems")
 def full_name = "local-1"
end
x=LocalGem.new
p [x.gem_dir==File.join(Dir.pwd,"gems","local-1"),x.extensions_dir.include?("extensions")]
