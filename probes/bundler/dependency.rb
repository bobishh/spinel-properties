# targets: Gem::Dependency#eql?
require "bundler"
a=Gem::Dependency.new("sample","=1")
b=Gem::Dependency.new("sample","=1")
p [a.eql?(a),a.eql?(b),a.eql?(Gem::Dependency.new("sample","=2")),a.eql?(nil)]
