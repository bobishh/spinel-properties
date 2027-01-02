# targets: Gem::Resolv::DNS::Query#encode_rdata Gem::Resolv::DNS::Resource#encode_rdata Gem::Resolv::DNS::Query.decode_rdata Gem::Resolv::DNS::Resource.decode_rdata Gem::Resolver::Set#prefetch Gem::Resolver::Set#find_all Gem::TSort#tsort_each_node Gem::TSort#tsort_each_child Gem::Molinillo::DependencyGraph::Action.action_name Gem::Molinillo::DependencyGraph::Action#up Gem::Molinillo::DependencyGraph::Action#down
require "rubygems"
require "rubygems/resolver"
require "rubygems/vendor/resolv/lib/resolv"
d = Gem::Resolv::DNS
encoder = d::Message::MessageEncoder.new { |io| io.put_bytes("") }
begin
  d::Query.new.encode_rdata(encoder) # outcome Gem::Resolv::DNS::EncodeError
rescue d::EncodeError => ex
  p ex.message
end
begin
  d::Resource.new.encode_rdata(encoder) # outcome NotImplementedError
rescue NotImplementedError => ex
  p ex.class.name
end
d::Message::MessageDecoder.new(encoder.to_s) do |io|
  begin
    d::Query.decode_rdata(io) # outcome Gem::Resolv::DNS::DecodeError
  rescue d::DecodeError => ex
    p ex.message
  end
  begin
    d::Resource.decode_rdata(io) # outcome NotImplementedError
  rescue NotImplementedError => ex
    p ex.class.name
  end
end
set = Gem::Resolver::Set.new
req = Gem::Resolver::DependencyRequest.new(Gem::Dependency.new("fixture"),nil)
set.prefetch([req])
begin
  set.find_all(req) # outcome NotImplementedError
rescue NotImplementedError => ex
  p ex.class.name
end
sorter = Object.new.extend(Gem::TSort)
begin
  sorter.tsort_each_node { |node| p node } # outcome NotImplementedError
rescue NotImplementedError => ex
  p ex.class.name
end
begin
  sorter.tsort_each_child("root") { |child| p child } # outcome NotImplementedError
rescue NotImplementedError => ex
  p ex.class.name
end
graph = Gem::Molinillo::DependencyGraph.new
action = Gem::Molinillo::DependencyGraph::Action.new
begin
  action.class.action_name # outcome RuntimeError
rescue RuntimeError => ex
  raise unless ex.message == "Abstract"
  p ex.message
end
begin
  action.up(graph) # outcome RuntimeError
rescue RuntimeError => ex
  raise unless ex.message == "Abstract"
  p ex.message
end
begin
  action.down(graph) # outcome RuntimeError
rescue RuntimeError => ex
  raise unless ex.message == "Abstract"
  p ex.message
end
