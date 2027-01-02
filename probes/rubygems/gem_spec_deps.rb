# targets: Gem::Specification#add_dependency Gem::Specification#add_runtime_dependency Gem::Specification#add_development_dependency Gem::Specification#dependencies Gem::Specification#development_dependencies Gem::Specification#runtime_dependencies Gem::Specification#normalize Gem::Specification#has_test_suite? Gem::Specification#has_unit_tests? Gem::Specification#add_bindir Gem::Specification#lib_files Gem::Specification#sanitize Gem::Specification#sanitize_string Gem::Specification#validate_for_resolution
require "rubygems"
s = Gem::Specification.new("demo","1.2")
s.summary = "Sample"
s.author = "A"
s.files = ["lib/z.rb","lib/z.rb","tools/a","lib/a.rb"]
s.extra_rdoc_files = ["notes"]
s.add_dependency("foo", "< 3")
s.add_runtime_dependency("bar")
s.add_development_dependency("docs", "1.0")
p [:deps, s.dependencies.map(&:name), s.runtime_dependencies.map(&:name), s.development_dependencies.map(&:name)]
p [:before, s.has_test_suite?, s.has_unit_tests?, s.add_bindir(nil)]
s.test_file = "test/demo.rb"
s.normalize
s.sanitize
p [:after, s.files, s.lib_files, s.has_test_suite?, s.has_unit_tests?, s.add_bindir(["a", "b"]), s.sanitize_string(nil)]
p [:valid, s.validate_for_resolution.class]
begin
  Gem::Specification.new.validate_for_resolution
rescue Gem::InvalidSpecificationException => e
  p [:invalid, e.class]
end
