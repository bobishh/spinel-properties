# targets: Gem::Specification#base_dir Gem::Specification#bin_dir Gem::Specification#bin_file Gem::Specification#build_info_dir Gem::Specification#build_info_file Gem::Specification#cache_dir Gem::Specification#cache_file Gem::Specification#doc_dir Gem::Specification#gems_dir Gem::Specification#raw_require_paths Gem::Specification#require_paths= Gem::Specification#ri_dir Gem::Specification#spec_dir Gem::Specification#spec_file Gem::BasicSpecification#loaded_from= Gem::BasicSpecification#loaded_from Gem::BasicSpecification#default_gem? Gem::BasicSpecification#default_gem_priority Gem::BasicSpecification#base_dir_priority Gem::BasicSpecification#full_name Gem::BasicSpecification#gem_build_complete_path Gem::BasicSpecification#gem_dir Gem::BasicSpecification#extensions_dir Gem::BasicSpecification#extension_dir= Gem::BasicSpecification#extension_dir Gem::BasicSpecification#full_gem_path Gem::BasicSpecification#full_gem_path= Gem::BasicSpecification#lib_dirs_glob Gem::BasicSpecification#source_paths Gem::BasicSpecification#require_paths Gem::BasicSpecification#full_require_paths Gem::BasicSpecification#_deprecated_datadir Gem::BasicSpecification#datadir Gem::BasicSpecification#to_fullpath Gem::BasicSpecification#base_dir= Gem::BasicSpecification#ignored= Gem::BasicSpecification#ignored? Gem::BasicSpecification#contains_requirable_file? Gem::BasicSpecification#installable_on_platform? Gem::BasicSpecification#this
require "rubygems"
s = Gem::Specification.new("demo","1.0")
s.loaded_from = "sample/specifications/demo-1.0.gemspec"
s.base_dir = "sample"
s.require_paths = ["src","lib"]
p [:name, s.loaded_from, s.full_name, s.default_gem?, s.default_gem_priority, s.base_dir_priority(["other","sample"]), s.this.equal?(s)]
p [:root, s.base_dir, s.gems_dir, s.spec_dir, s.spec_file, s.cache_dir, s.cache_file, s.build_info_dir, s.build_info_file]
p [:paths, s.gem_dir.end_with?("gems/demo-1.0"), s.extensions_dir.include?("extensions"), s.full_gem_path.end_with?("gems/demo-1.0")]
s.full_gem_path = "sample/gems/demo-1.0"
s.extension_dir = "sample/extensions/demo"
p [:dirs, s.extension_dir, s.gem_build_complete_path, s.raw_require_paths, s.require_paths, s.full_require_paths.map { |v| File.basename(v) }, s.lib_dirs_glob, s.source_paths]
p [:bin, File.basename(s.bin_dir), File.basename(s.bin_file("a")), s.doc_dir, s.ri_dir]
Gem::Deprecate.skip_during do
  p [:datadir, s.datadir == s._deprecated_datadir, s.datadir.end_with?("data/demo")]
end
s.ignored = true
p [:ignored, s.ignored?, s.contains_requirable_file?("missing"), s.to_fullpath("missing"), s.installable_on_platform?("ruby")]
