# targets: Gem::Ext::Builder#build_extensions Gem::Ext::Builder#write_gem_make_out Gem::Ext::Builder#build_error Gem::Ext::Builder#build_extension
require "rubygems"
require "rubygems/ext"
require "fileutils"
spec = Gem::Specification.new("paper", "1")
spec.loaded_from = File.expand_path("fixture/specifications/paper-1.gemspec")
spec.extension_dir = File.expand_path("fixture/extension")
builder = Gem::Ext::Builder.new(spec, [])
p builder.build_extensions
log = builder.write_gem_make_out("initial")
p File.read(log)
begin
  builder.build_error("example error") # outcome Gem::Ext::BuildError
rescue Gem::Ext::BuildError => error
  p error.message.include?("example error"), File.read(log)
end
begin
  builder.build_extension("unsupported", "unused") # outcome Gem::Ext::BuildError
rescue Gem::Ext::BuildError => error
  p error.message.include?("No builder"), File.read(log)
end
