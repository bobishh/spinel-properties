# targets: REXML::Light::Node#namespace
require "rubygems"
require "rexml/document"
require "rexml/parsers/lightparser"
tree = REXML::Parsers::LightParser.new('<note xmlns:m="urn:sample"/>').parse
node = REXML::Light::Node.new(tree[1])
begin
  p node.namespace("m")
rescue NoMethodError => error
  p [error.class, error.name]
end
