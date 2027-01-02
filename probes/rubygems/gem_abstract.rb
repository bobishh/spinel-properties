# targets: Gem::BasicSpecification#activated? Gem::BasicSpecification#base_dir Gem::BasicSpecification#gems_dir Gem::BasicSpecification#name Gem::BasicSpecification#platform Gem::BasicSpecification#raw_require_paths Gem::BasicSpecification#stubbed? Gem::BasicSpecification#to_spec Gem::BasicSpecification#version Gem::BasicSpecification#internal_init
require "rubygems"
s = Gem::BasicSpecification.new
s.internal_init
[:activated?, :base_dir, :gems_dir, :name, :platform, :raw_require_paths, :stubbed?, :to_spec, :version].each do |name|
  begin
    p [name, s.public_send(name)]
  rescue NotImplementedError => e
    p [name, e.class]
  end
end
