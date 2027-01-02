# targets: Gem::Specification._all Gem::Specification.all Gem::Specification.all= Gem::Specification.all_names Gem::Specification.each Gem::Specification.add_spec Gem::Specification.remove_spec Gem::Specification.specification_record Gem::Specification.stubs Gem::Specification.stubs_for Gem::Specification.find_active_stub_by_path Gem::Specification.find_by_path Gem::Specification.find_inactive_by_path Gem::Specification.find_unloaded_by_path Gem::Specification.find_all_by_full_name Gem::Specification.find_by_full_name Gem::Specification.latest_specs Gem::Specification.latest_spec_for Gem::Specification.unresolved_deps Gem::Specification.find_in_unresolved Gem::Specification.find_in_unresolved_tree
require "rubygems"
k = Gem::Specification
previous = k.instance_variable_get(:@specification_record)
pending = k.instance_variable_get(:@unresolved_deps)
reqs = Gem.instance_variable_get(:@env_requirements_by_name)
begin
  k.instance_variable_set(:@specification_record, Gem::SpecificationRecord.new([]))
  k.instance_variable_set(:@unresolved_deps, {})
  Gem.instance_variable_set(:@env_requirements_by_name, {"fixture_demo" => Gem::Requirement.default, "fixture_consumer" => Gem::Requirement.new(">= 2")})
  a = k.new("fixture_demo","1.0")
  b = k.new("fixture_demo","2.a")
  c = k.new("fixture_consumer","1")
  c.add_dependency("fixture_demo", ">= 1")
  k.all = [c,b,a]
  p [:record, k.specification_record.class, k._all.size, k.all_names, k.stubs.size, k.stubs_for("fixture_demo").map(&:full_name)]
  Gem::Deprecate.skip_during { p [:all, k.all.size] }
  p [:latest, k.latest_specs.map(&:full_name), k.latest_spec_for("fixture_demo").full_name]
  p [:found, k.find_all_by_full_name(a.full_name).size, k.find_by_full_name("missing"), k.find_by_full_name(b.full_name) == b]
  names = []
  k.each { |item| names << item.full_name }
  k.remove_spec(c)
  p [:drop, names, k.all_names]
  k.add_spec(c)
  p [:add, k.all_names]
  k.all = []
  p [:paths, k.find_by_path("x"), k.find_inactive_by_path("x"), k.find_unloaded_by_path("x"), k.find_active_stub_by_path("x")]
  p [:unresolved, k.unresolved_deps.empty?, k.find_in_unresolved("x"), k.find_in_unresolved_tree("x")]
ensure
  k.instance_variable_set(:@specification_record, previous)
  k.instance_variable_set(:@unresolved_deps, pending)
  Gem.instance_variable_set(:@env_requirements_by_name, reqs)
end
