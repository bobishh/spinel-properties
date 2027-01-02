# targets: Gem::Resolver#output Gem::Resolver#resolve Gem::RequestSet#resolve Gem::RequestSet#resolve_current Gem::Resolver.for_current_gems Gem::RequestSet::Lockfile.build Gem::RequestSet::Lockfile#platforms Gem::RequestSet#resolver Gem::RequestSet#sorted_requests Gem::RequestSet#specs Gem::RequestSet#tsort_each_node Gem::RequestSet#tsort_each_child Gem::RequestSet::Lockfile.requests_to_deps Gem::RequestSet::Lockfile#relative_path_from Gem::RequestSet::Lockfile#spec_groups Gem::RequestSet::Lockfile#add_GEM Gem::RequestSet::Lockfile#add_GIT Gem::RequestSet::Lockfile#add_PATH Gem::RequestSet::Lockfile#add_PLATFORMS Gem::RequestSet::Lockfile#add_DEPENDENCIES Gem::RequestSet::Lockfile#to_s Gem::RequestSet::Lockfile#write
ENV["DEBUG_RESOLVER"] = "1"
require "rubygems"
require "rubygems/request_set"
require "rubygems/resolver"
require "rubygems/vendor/uri/lib/uri"
require "stringio"
set = Gem::RequestSet.new
set.remote = false
set.gem("fixture","~> 1")
lock = Gem::Resolver::LockSet.new([Gem::Source.new("https://example.invalid/")])
app = lock.add("fixture","1.2","ruby").first
app.add_dependency(Gem::Dependency.new("libfixture",">=1"))
lock.add("libfixture","2","ruby")
report = StringIO.new
old = $stdout
begin
  $stdout = report
  solver = Gem::Resolver.new(set.dependencies,lock)
  target = solver.output
  solved = solver.resolve
  requests = set.resolve(lock)
  other = Gem::RequestSet.new
  other.remote = false
  current = other.resolve_current
  local = Gem::Resolver.for_current_gems([])
  object = Gem::RequestSet::Lockfile.build(other,"blank.rb")
ensure
  $stdout = old
end
p target.equal?(report),solved.map(&:name),requests.map(&:name),current,local.class.name,object.platforms
p set.resolver.class.name,set.sorted_requests.map(&:full_name),set.specs.map(&:name)
set.tsort_each_node { |node| p node.name }
set.tsort_each_child(requests.find { |req| req.name == "fixture" }) { |child| p child.name }
deps = Gem::RequestSet::Lockfile.requests_to_deps(requests)
output = Gem::RequestSet::Lockfile.new(set,"fixture.rb",deps)
p output.relative_path_from("lib/test","."),output.spec_groups.keys.map(&:name)
lines = []
output.add_GEM(lines,output.spec_groups)
output.add_GIT(lines,[])
output.add_PATH(lines,[])
output.add_PLATFORMS(lines)
output.add_DEPENDENCIES(lines)
p lines.join("\n") == output.to_s
output.write
p File.read("fixture.rb.lock")
