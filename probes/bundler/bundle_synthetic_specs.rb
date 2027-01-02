# targets: Bundler::RubygemsIntegration#plain_specs Bundler::RubygemsIntegration#plain_specs= Bundler::RubygemsIntegration#find_bundler Bundler::RubygemsIntegration#find_name Bundler::RubygemsIntegration#installed_specs
require "bundler"
r = Bundler.rubygems
k = Gem::Specification
old = k.instance_variable_get(:@specification_record)
begin
  k.instance_variable_set(:@specification_record,Gem::SpecificationRecord.new([]))
  r.plain_specs = []
  p [:empty, r.installed_specs.empty?, r.find_name("sample").empty?]
  a = k.new("bundler","1.1")
  b = k.new("fixture","1.2")
  r.plain_specs = [a,b]
  p [:entries, r.plain_specs.map(&:name), r.find_name("fixture").map(&:full_name), r.find_bundler("1.1").equal?(a), r.find_bundler("0")]
ensure
  k.instance_variable_set(:@specification_record, old)
end
