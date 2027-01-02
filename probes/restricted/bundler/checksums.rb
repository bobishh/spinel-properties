# targets: Bundler::Checksum.from_gem Bundler::SharedHelpers#digest Bundler::Checksum.from_gem_package Bundler::SharedHelpers#root Bundler::SharedHelpers#pwd Bundler::Settings#ignore_config? Bundler::Settings#key_for Bundler::Settings.key_for Bundler::Settings.key_to_s Bundler::Checksum#to_lock Bundler::Checksum#algo Bundler::Checksum#digest Bundler::Checksum.from_lock Bundler::Checksum.to_hexdigest Bundler::Checksum.from_api Bundler::Checksum#== Bundler::Checksum#match? Bundler::Checksum#sources Bundler::Checksum::Source#== Bundler::Checksum::Source#type Bundler::Checksum#eql? Bundler::Checksum::Source#location Bundler::Checksum#same_source? Bundler::Checksum#hash Bundler::Checksum#to_s Bundler::Checksum::Source#to_s Bundler::Checksum#inspect Bundler::Checksum#merge! Bundler::Checksum#formatted_sources Bundler::Checksum#removable? Bundler::Checksum::Source#removable? Bundler::Checksum#removal_instructions Bundler::Checksum::Source#removal Bundler::Checksum::Store#missing? Bundler::LazySpecification#lock_name Bundler::LazySpecification#name_tuple Bundler::Checksum::Store#register Bundler::Checksum::Store#replace Bundler::Checksum::Store#merge! Bundler::Checksum::Store#inspect Bundler::Checksum::Store#empty? Bundler::LazySpecification#source Bundler::Checksum::Store#to_lock
require "rubygems"
require "rubygems/package"
require "bundler"
require "bundler/checksum"
require "stringio"
File.write("Gemfile","gem 'example'")
File.write("demo.gem","local fixture data")
c = Bundler::Checksum
sample = c.from_gem(StringIO.new("local fixture data"),"demo.gem")
package = Gem::Package.new("demo.gem")
from_package = c.from_gem_package(package)
lock = c.from_lock(sample.to_lock,"Gemfile.lock:2")
api = c.from_api(sample.digest,"https://example.invalid")
p [sample == lock,sample.eql?(from_package),sample.same_source?(api),lock.match?(sample),sample.hash == api.hash,sample.algo,sample.digest,sample.to_s,sample.to_lock,sample.inspect.include?("demo.gem")]
sample.merge!(lock)
p [sample.formatted_sources,sample.removable?,sample.removal_instructions]
s = sample.sources.first
p [s.type,s.location,s.removable?,s.removal,s.to_s,s == lock.sources.first,c.to_hexdigest(api.digest) == sample.digest]
spec = Bundler::LazySpecification.new("demo",Gem::Version.new("1"),"ruby")
spec.source = Bundler::Source::Rubygems.new
store = c::Store.new
p store.missing?(spec)
store.register(spec,sample)
store.replace(spec,from_package)
other = c::Store.new
other.register(spec,api)
store.merge!(other)
p [store.inspect.include?("size=1"),store.empty?(spec),store.to_lock(spec)]
