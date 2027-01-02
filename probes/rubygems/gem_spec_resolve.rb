# targets: Gem.env_requirement Gem::Specification.find_all_by_name Gem::Specification.find_by_name Gem::Specification#conflicts Gem::Specification#has_conflicts? Gem::Specification#raise_if_conflicts Gem::Specification#dependent_gems Gem::Specification#dependent_specs Gem::Specification#traverse Gem::SpecificationRecord#find_all_by_name Gem::Dependency#matching_specs Gem::Dependency#to_specs Gem::Dependency#to_spec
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
  d = c.dependencies.first
  p [:req, Gem.env_requirement(a.name).to_s, k.find_all_by_name(a.name).map(&:full_name), k.find_by_name(a.name).full_name]
  p [:select, k.specification_record.find_all_by_name(a.name, "< 1").size, d.to_spec.full_name, d.matching_specs.map(&:full_name), d.to_specs.map(&:full_name)]
  p [:reverse, a.dependent_gems.map { |row| row.first.full_name }, c.dependent_specs.map(&:full_name)]
  c.traverse { |from, dep, to, path| p [:edge, from.full_name, dep.name, to.full_name, path.map(&:full_name)] }
  p [:conflicts, a.has_conflicts?, c.has_conflicts?, c.conflicts.keys.map(&:full_name)]
  begin
    c.raise_if_conflicts
  rescue Gem::ConflictError => e
    p [:error, e.target.full_name]
  end
ensure
  k.instance_variable_set(:@specification_record, previous)
  k.instance_variable_set(:@unresolved_deps, pending)
  Gem.instance_variable_set(:@env_requirements_by_name, reqs)
end
