# targets: Gem::Resolver::InstalledSpecification#install Gem::Resolver::VendorSpecification#install Gem::Resolver::GitSpecification#install Gem::Resolver::LockSpecification#install Gem::Resolver::Specification#install Gem::DependencyInstaller#in_background Gem::DependencyInstaller#resolve_dependencies Gem::DependencyInstaller#install Gem::RequestSet#install_into Gem::RequestSet#install Gem::RequestSet#install_hooks Gem::RequestSet#install_from_gemdeps
require "rubygems"
require "rubygems/installer"
require "rubygems/dependency_installer"
require "rubygems/request_set"
require "rubygems/resolver"
require "rubygems/package/old"
require "fileutils"
IO::NULL = File.expand_path("resolver.log")
Gem.load_yaml
root = File.expand_path("fixture")
FileUtils.mkdir_p("fixture/specifications")
File.write("fixture/specifications/paper-1.gemspec", 'Gem::Specification.new("paper", "1")')
Gem.use_paths(root, [root])
Gem::Specification.reset
spec = Gem::Specification.find_by_name("paper")
set = Gem::Resolver::Set.new
Gem::Resolver::InstalledSpecification.new(set, spec).install { |installer| p installer }
Gem::Resolver::VendorSpecification.new(set, spec).install { |installer| p installer }
Gem::Resolver::GitSpecification.new(set, spec).install { |installer| p installer.spec.name }
locked = Gem::Resolver::LockSpecification.new(set, "paper", spec.version, [], "ruby")
locked.install(install_dir: root) { |installer| p installer }
archive = "MD5SUM = nil\n__END__\n#{spec.to_yaml}---\n[]\n---\n"
File.write("paper-1.gem", archive)
source = Gem::Source::SpecificFile.new("paper-1.gem")
local = Gem::Resolver::LocalSpecification.new(set, source.spec, source)
local.install(install_dir: root) { |installer| p installer.spec.full_name; break }
dep = Gem::DependencyInstaller.new(domain: :local, build_docs_in_background: false)
dep.in_background("docs") { p :inline }
p dep.resolve_dependencies("paper-1.gem", Gem::Requirement.default).sorted_requests.map(&:full_name)
begin
  dep.install("absent-example") # outcome Gem::UnsatisfiableDependencyError
rescue Gem::UnsatisfiableDependencyError => error
  p error.name
end
empty = Gem::RequestSet.new
empty.resolve_current
p empty.install_into(root), empty.install(install_dir: root)
empty.install_hooks([], {})
File.write("gem.deps.rb", "")
Gem::RequestSet.new.install_from_gemdeps(gemdeps: "gem.deps.rb", domain: :local, explain: true, without_groups: [])
p File.exist?("gem.deps.rb.lock")
