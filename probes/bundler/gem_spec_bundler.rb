# targets: Gem::Specification#extension_dir Gem::Specification#extensions_dir Gem::Specification#full_gem_path Gem::Specification#gem_dir Gem::Specification#git_version Gem::Specification#groups Gem::Specification#insecurely_materialized? Gem::Specification#load_paths Gem::Specification#loaded_from Gem::Specification#lock_name Gem::Specification#nondevelopment_dependencies Gem::Specification#relative_loaded_from Gem::Specification#relative_loaded_from= Gem::Specification#remote Gem::Specification#remote= Gem::Specification#rg_extension_dir Gem::Specification#rg_full_gem_path Gem::Specification#rg_loaded_from Gem::Specification#to_gemfile Gem::Specification::AllowSettingSource#source Gem::Specification::AllowSettingSource#source=
require "bundler"
s = Gem::Specification.new("sample","1.0")
s.loaded_from = "fixture/specifications/sample-1.0.gemspec"
s.remote = :remote
s.source = :local
s.relative_loaded_from = nil
s.add_dependency("core", ">= 2")
s.add_development_dependency("docs")
p [:origin, s.source, s.remote, s.loaded_from, s.relative_loaded_from, s.rg_loaded_from, s.git_version, s.insecurely_materialized?]
p [:layout, s.extension_dir == s.rg_extension_dir, s.extensions_dir.include?("extensions"), s.full_gem_path == s.rg_full_gem_path, s.gem_dir == s.full_gem_path, s.load_paths.map { |x| File.basename(x) }]
p [:deps, s.lock_name, s.groups, s.nondevelopment_dependencies.map(&:name), s.to_gemfile]
