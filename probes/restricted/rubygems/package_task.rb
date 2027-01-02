# targets: Gem::PackageTask#init Gem::PackageTask#gem_spec= Gem::PackageTask#gem_spec Gem::PackageTask#define
require "rubygems"
require "rubygems/package_task"
spec = Gem::Specification.new("sample","2")
spec.files = ["example.rb"]
pkg = Gem::PackageTask.new(spec)
pkg.init(spec)
pkg.gem_spec = spec.dup
p pkg.gem_spec.full_name,pkg.package_files.to_a
pkg.define
p Rake::Task.task_defined?("gem"),Rake::Task["gem"].prerequisites
