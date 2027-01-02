# targets: Gem::BasicSpecification#full_name_with_location Gem::BasicSpecification#matches_for_glob Gem::BasicSpecification#plugins Gem::Specification#build_args Gem::Specification#installation_missing? Gem::Specification.gemspec_stubs_in Gem::Specification#validate Gem::Specification.load Bundler.load_gemspec Bundler.load_gemspec_uncached
ENV.replace("HOME" => Dir.pwd, "GEM_HOME" => "sample", "GEM_PATH" => "sample", "GEM_SPEC_CACHE" => "index")
require "bundler"
Gem.clear_paths
Gem.instance_variable_set(:@default_specifications_dir, "defaults")
spec = Gem::Specification.new("item", "1.0")
spec.loaded_from = "fixtures/item-1.0.gemspec"
spec.base_dir = "sample"
spec.full_gem_path = "item"
p [:before, spec.full_name_with_location, spec.installation_missing?, spec.build_args]
spec.base_dir = "alternative"
Dir.mkdir("item")
Dir.mkdir("item/lib")
File.write("item/lib/rubygems_plugin.rb", "# sample\n")
File.write("item/lib/other.rb", "# sample\n")
Dir.mkdir("alternative")
Dir.mkdir("alternative/build_info")
File.write(spec.build_info_file, "  first  \n\nsecond\n")
p [:after, spec.full_name_with_location, spec.installation_missing?, spec.build_args]
p [:files, spec.matches_for_glob("*.rb").map { |f| File.basename(f) }]
p [:plugins, spec.plugins.map { |f| File.basename(f) }]
Dir.mkdir("fixtures")
File.write(spec.loaded_from, "# header\n# stub: item 1.0 ruby lib\n# end\n")
stubs = Gem::Specification.gemspec_stubs_in("fixtures", "*.gemspec") do |file|
  Gem::StubSpecification.gemspec_stub(file, "fixtures", "item")
end
p [:header, stubs.map(&:full_name)]
spec.summary = "Example"
spec.authors = ["Example"]
p [:valid, spec.validate(false)]
p [:missing, Gem::Specification.load("absent.gemspec")]
begin
  Bundler.load_gemspec("absent.gemspec")
rescue Errno::ENOENT => e
  p [:cached_missing, e.class]
end
begin
  Bundler.load_gemspec_uncached("absent.gemspec")
rescue Errno::ENOENT => e
  p [:uncached_missing, e.class]
end
