# targets: URI::Generic#+ URI::Generic#- URI::Generic#== URI::Generic#coerce URI::Generic#eql? URI::Generic#hash URI::Generic#merge URI::Generic#merge! URI::Generic#normalize URI::Generic#normalize! URI::Generic#route_from URI::Generic#route_to URI::Generic#find_proxy URI::Generic.use_proxy?
require "uri"
x = URI.parse("http://EXAMPLE.invalid/a/file")
y = x.merge("b?q=1")
p [:path, x + "b", y - x, y.route_from(x), x.route_to(y)]
p [:same, x == x.normalize, x.eql?(x.dup), x.hash == x.dup.hash, x.coerce("rel")]
p [:change, x.normalize!.class, x.to_s, x.merge!("b").class, x.to_s]
p [:proxy, x.find_proxy({}), URI::Generic.use_proxy?("a.invalid", nil, 80, ".invalid")]
