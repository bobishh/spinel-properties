# targets: Gem::DependencyResolutionError#conflict Gem::DependencyResolutionError#conflicting_dependencies Gem::ImpossibleDependenciesError#build_message Gem::ImpossibleDependenciesError#conflicts Gem::ImpossibleDependenciesError#dependency Gem::ImpossibleDependenciesError#request Gem::UnsatisfiableDependencyError#dependency Gem::UnsatisfiableDependencyError#errors Gem::UnsatisfiableDependencyError#errors= Gem::UnsatisfiableDependencyError#name Gem::UnsatisfiableDependencyError#version
require "rubygems"
a = Gem::Dependency.new("demo","< 2")
b = Gem::Dependency.new("demo","> 3")
conflict = Struct.new(:conflicting_dependencies,:explanation).new([a,b], "no version")
e = Gem::DependencyResolutionError.new(conflict)
p [:resolution, e.conflict.equal?(conflict), e.conflicting_dependencies.map(&:to_s)]
request = Struct.new(:requester,:dependency).new(nil, a)
i = Gem::ImpossibleDependenciesError.new(request, {a => conflict})
p [:impossible, i.conflicts.size, i.request.equal?(request), i.dependency == a, i.build_message]
r = Gem::Resolver::DependencyRequest.new(a,nil)
u = Gem::UnsatisfiableDependencyError.new(r)
p [:initial, u.name, u.version.to_s, u.dependency.equal?(r), u.errors]
u.errors = [:missing]
p [:assigned, u.errors]
