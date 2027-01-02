# targets: Bundler::LockfileParser.bundled_with Bundler::Definition.build Bundler::Dsl.evaluate Bundler::SourceList#path_sources Bundler::Definition#lockfile Bundler::Definition#sources Bundler::Definition#platforms Bundler::Definition#relevant_deps? Bundler::SpecSet#each Bundler::Definition#unlocking? Bundler::Definition#with_cache! Bundler::Definition#resolve Bundler::Definition#no_resolve_needed? Bundler::Definition#current_dependencies Bundler::Definition#dependencies Bundler::Definition#filter_relevant Bundler::Definition#groups Bundler::Definition#dependencies_for Bundler::Definition#nothing_changed? Bundler::Definition#gem_version_promoter Bundler::Definition#write_lock Bundler::Definition#to_lock Bundler::LockfileGenerator.generate Bundler::LockfileGenerator#generate! Bundler::LockfileGenerator#definition Bundler::LockfileGenerator#out Bundler::Definition#locked_checksums Bundler::Definition#locked_gems Bundler::Definition#locked_ruby_version Bundler::Definition#ruby_version Bundler::Definition#bundler_version_to_lock Bundler::Definition#cooldown_skipped Bundler::Definition#requested_dependencies Bundler::Definition#specs Bundler::LockfileParser::Position#advance! Bundler::LockfileParser#specs Bundler::GemVersionPromoter#level Bundler::Definition#ensure_equivalent_gemfile_and_lockfile Bundler::Definition#validate_runtime! Bundler::Definition#validate_ruby! Bundler::Definition#validate_platforms! Bundler::Definition#check! Bundler::Definition#missing_specs Bundler::LockfileParser.sections_to_ignore Bundler::LockfileParser.unknown_sections_in_lockfile Bundler::LockfileParser.sections_in_lockfile Bundler::Definition#requested_specs Bundler::Definition#specs_for Bundler::Definition#gemfiles Bundler::RubyDsl#ruby Bundler::RubyDsl#normalize_ruby_file Bundler::Dsl#gemfile Bundler::Dsl#group Bundler::Dsl#platforms Bundler::Dsl#install_if Bundler::Definition#locked_ruby_version_object Bundler::Definition#prefer_local! Bundler::SourceList#prefer_local! Bundler::Source#prefer_local! Bundler::Source::Rubygems#prefer_local! Bundler::Resolver::Package#consider_remote_versions! Bundler::Thor::Base.included Bundler::Thor::Invocation.included Bundler::LazySpecification#eql? Bundler::Definition#new_specs Bundler::SpecSet#- Bundler::Definition#removed_specs Bundler::Definition#new_deps Bundler::Definition#locked_dependencies Bundler::Definition#deleted_deps Bundler::Definition#missing_specs? Bundler::Definition#spec_git_paths Bundler::Definition#add_platform Bundler::Definition#remove_platform Bundler::Definition#normalize_platforms Bundler::SpecSet#normalize_platforms! Bundler::SpecSet#incomplete_for_platform? Bundler::SpecSet#incomplete_specs_for_platform Bundler::Definition#add_checksums Bundler::Definition.no_lock= Bundler::Definition#lockfile= Bundler::Definition#release_resolution_memory! Bundler::SourceList#release_resolution_memory! Bundler::Source::Rubygems#release_resolution_memory! Bundler::LockfileParser#platforms Bundler::LockfileParser#most_specific_locked_platform Bundler::LockfileParser#bundler_version Bundler::LockfileParser#ruby_version Bundler::LockfileParser#dependencies Bundler::LockfileParser#sources Bundler::LockfileParser#checksums Bundler::Source::Rubygems#== Bundler::Source::Rubygems#remotes= Bundler::Source::Rubygems#remote_cooldowns Bundler::Source::Rubygems#remote_cooldowns= Bundler::LockfileParser#metadata_source Bundler::LazySpecification#replace_source_with! Bundler::Index#use Bundler::Index#add Bundler::Index#subset? Bundler::Index#[] Bundler::Index#dependencies_eql? Bundler::LockfileParser#may_include_redundant_platform_specific_gems? Bundler::Definition#locked_deps Bundler::LockfileParser#valid? Bundler::Definition#current_locked_dependencies Bundler::LockfileParser::Position#line Bundler::LockfileParser::Position#column Bundler::LockfileParser::Position#to_s
require "rubygems"
require "bundler"
require "bundler/definition"
Bundler.ui = Bundler::UI::Silent.new
File.write("library.gemspec", <<~SPEC)
Gem::Specification.new do |s|
  s.name = "library"
  s.version = "1.0.2"
  s.authors = ["Fixture"]
  s.summary = "Offline test library"
  s.require_paths = ["lib"]
  s.add_runtime_dependency "helper", "~> 2.0"
end
SPEC
File.write("helper.gemspec", <<~SPEC)
Gem::Specification.new do |s|
  s.name = "helper"
  s.version = "2.1"
  s.authors = ["Fixture"]
  s.summary = "Offline dependency"
end
SPEC
File.write(".ruby-version", "ruby-4.0.10\n")
File.write("Gemfile", <<~GEMS)
ruby file: ".ruby-version"
path "." do
  group :test do
    platforms :ruby do
      install_if true do
        gem "library", "~> 1.0"
      end
    end
  end
end
GEMS
d = Bundler::Definition.build("Gemfile", "Gemfile.lock", false)
d.prefer_local!
d.setup_domain!(local: true)
d.with_cache!
d.resolve_with_cache!
d.validate_ruby!
d.validate_platforms!
d.validate_runtime!
begin
  d.new_specs # outcome=BundlerRemovedError
rescue Bundler::RemovedError => e
  p e.class.name
end
begin
  d.removed_specs # outcome=BundlerRemovedError
rescue Bundler::RemovedError => e
  p e.class.name
end
p [d.groups,d.gemfiles.map(&:basename).map(&:to_s),d.dependencies.map(&:name),d.new_deps.map(&:name),d.deleted_deps.size]
p [d.specs.map(&:name).sort,d.missing_specs.size,d.missing_specs?,d.requested_specs.map(&:name).sort,d.requested_dependencies.map(&:name)]
p [d.current_dependencies.map(&:name),d.filter_relevant(d.dependencies).size,d.relevant_deps?(d.dependencies.first),d.dependencies_for([:test]).size,d.specs_for([:test]).map(&:name).sort,d.resolve.names.sort,d.spec_git_paths,d.cooldown_skipped.size]
p [d.bundler_version_to_lock.to_s,d.gem_version_promoter.level,d.locked_checksums,d.nothing_changed?,d.no_resolve_needed?,d.unlocking?,d.ruby_version.to_s,d.sources.path_sources.size]
d.add_platform(Gem::Platform.new("java"))
d.remove_platform(Gem::Platform.new("java"))
d.normalize_platforms
d.add_checksums
Bundler::Definition.no_lock = false
d.lockfile = Pathname.new("Gemfile.lock")
d.lock
d.write_lock(d.lockfile, true)
d.release_resolution_memory!
e = Bundler::Dsl.evaluate("Gemfile","Gemfile.lock",false)
e.check!
e.ensure_equivalent_gemfile_and_lockfile
p [e.locked_deps.size,e.locked_dependencies.size,e.locked_gems.valid?,e.current_locked_dependencies.size,e.locked_ruby_version,e.locked_ruby_version_object.to_s,e.platforms.any?]
l = e.to_lock
g = Bundler::LockfileGenerator.new(e)
g.generate!
p [g.definition == e,g.out == l,Bundler::LockfileGenerator.generate(e) == l]
parser = Bundler::LockfileParser
p [parser.bundled_with.to_s,parser.sections_in_lockfile(l),parser.unknown_sections_in_lockfile(l + "\nEXTRA\n"),parser.sections_to_ignore(Gem::Version.new("2.0"))]
x = parser.new(l)
p [x.sources.size,x.specs.map(&:name).sort,x.platforms.size,x.ruby_version,x.bundler_version.to_s,x.checksums,x.dependencies.keys,x.metadata_source.class.name,x.may_include_redundant_platform_specific_gems?,x.most_specific_locked_platform.class.name]
pos = parser::Position.new(1, 1)
pos.advance!("GEM\n  specs")
p [pos.line,pos.column,pos.to_s]
begin
  d.specs - e.specs # outcome=BundlerRemovedError
rescue Bundler::RemovedError => error
  p error.class.name
end
