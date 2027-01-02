# targets: DRb::DRbURIOption#== DRb::DRbURIOption#eql? DRb::DRbURIOption#hash DRb::DRbURIOption#option DRb::DRbURIOption#to_s
require "drb"
[nil, "local", ""].each do |v|
  a = DRb::DRbURIOption.new(v)
  b = DRb::DRbURIOption.new(v.to_s)
  p [:option, a.option, a.to_s, a == b, a.eql?(b), a.hash == b.hash, a == v]
end
