# targets: Gem::Resolver::InstallerSet#remote= Gem::Resolver::InstallerSet#ignore_installed= Gem::Resolver::InstallerSet#ignore_dependencies= Gem::Resolver::InstallerSet#force= Gem::Resolver::InstallerSet#prerelease= Gem::Resolver::InstallerSet#consider_local? Gem::Resolver::InstallerSet#consider_remote? Gem::Resolver::InstallerSet#ignore_installed Gem::Resolver::InstallerSet#ignore_dependencies Gem::Resolver::InstallerSet#force Gem::Resolver::InstallerSet#remote_set Gem::Resolver::InstallerSet#add_local Gem::Resolver::InstallerSet#prefetch Gem::Resolver::InstallerSet#local? Gem::Resolver::InstallerSet#find_all Gem::Resolver::InstallerSet#errors Gem::Resolver::InstallerSet#add_always_install Gem::Resolver::InstallerSet#always_install Gem::Resolver::InstallerSet#inspect Gem::Resolver::InstallerSet#pretty_print Gem::DependencyInstaller#document Gem::DependencyInstaller#errors Gem::DependencyInstaller#installed_gems Gem::DependencyInstaller#consider_local? Gem::DependencyInstaller#consider_remote? Gem::DependencyInstaller#install_development_deps
require "rubygems"
require "rubygems/resolver"
require "rubygems/spec_fetcher"
require "rubygems/dependency_installer"
require "pp"
catalog = Gem::Resolver::InstallerSet.new(:local)
catalog.remote = false
catalog.ignore_installed = true
catalog.ignore_dependencies = false
catalog.force = false
catalog.prerelease = false
p catalog.consider_local?,catalog.consider_remote?,catalog.ignore_installed,catalog.ignore_dependencies,catalog.force,catalog.remote_set.class.name
dep = Gem::Dependency.new("fixture")
req = Gem::Resolver::DependencyRequest.new(dep,nil)
spec = Gem::Specification.new("fixture","1")
catalog.add_local("fixture",spec,Gem::Source::Local.new)
catalog.prefetch([req])
p catalog.local?("fixture").name,catalog.find_all(req).map(&:name),catalog.errors
catalog.add_always_install(dep)
p catalog.always_install.map(&:name),catalog.inspect.include?("fixture")
report = +""
q = PP.new(report)
q.guard_inspect_key { catalog.pretty_print(q) }
q.flush
p report.include?("fixture")
details = Gem::DependencyInstaller.new(domain: :local, development:true,dev_shallow:true)
p details.document,details.errors,details.installed_gems,details.consider_local?,details.consider_remote?,details.install_development_deps
