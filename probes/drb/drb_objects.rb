# targets: DRb::DRbObject.new_with DRb::DRbObject.new_with_uri DRb::DRbObject#== DRb::DRbObject#eql? DRb::DRbObject#hash DRb::DRbObject#__drbref DRb::DRbObject#__drburi DRb::DRbObject#_dump DRb::DRbObject._load DRb::DRbObject.prepare_backtrace DRb::DRbObject#respond_to?
require "drb"
k = DRb::DRbObject
url = "druby://example.invalid:1000"
a = k.new_with(url, 7)
b = k._load(a._dump(0))
c = k.new_with_uri(url + "?x")
p [:identity, a == b, a.eql?(b), a.hash == b.hash, a == c]
p [:url, a.__drburi, a.__drbref, c.__drbref.to_s]
p [:marshal, a.respond_to?(:_dump), a.respond_to?(:marshal_dump)]
error = RuntimeError.new("local")
error.set_backtrace(["source.rb:1", "source.rb:2"])
p [:trace, k.prepare_backtrace(url, error)]
