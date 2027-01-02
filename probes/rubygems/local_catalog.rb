# targets: Gem::Source::Local#download Gem::Source::Local#fetch_spec Gem::Source::Local#find_gem Gem::Source::Local#load_specs
require "rubygems"
local = Gem::Source::Local.new
p [:empty, local.load_specs(:complete), local.find_gem("fixture")]
spec = Gem::Specification.new("fixture", "1.0")
begin
  local.fetch_spec(spec.name_tuple)
rescue Gem::Exception => e
  p [:absent, e.class]
end
record = Struct.new(:spec).new(spec)
local.instance_variable_set(:@specs, {spec.name_tuple => ["fixture.gem", record]})
p [:cached, local.find_gem("fixture").full_name, local.fetch_spec(spec.name_tuple).equal?(spec), local.download(spec)]
