# targets: REXML::Light::Node#<< REXML::Light::Node#=~ REXML::Light::Node#[] REXML::Light::Node#[]= REXML::Light::Node#children REXML::Light::Node#each REXML::Light::Node#has_name? REXML::Light::Node#local_name REXML::Light::Node#local_name= REXML::Light::Node#name REXML::Light::Node#name= REXML::Light::Node#namespace REXML::Light::Node#namespace= REXML::Light::Node#node_type REXML::Light::Node#parent REXML::Light::Node#parent= REXML::Light::Node#prefix REXML::Light::Node#root REXML::Light::Node#size REXML::Light::Node#text= REXML::Light::Node#to_s REXML::Parsers::LightParser#add_listener REXML::Parsers::LightParser#parse REXML::Parsers::LightParser#rewind
require "rubygems"
require "rexml/document"
require "rexml/parsers/lightparser"
require "stringio"
parser = REXML::Parsers::LightParser.new(StringIO.new('<note id="a">hello</note>'))
class Events < Array
  def receive(event)
    self << event.first
  end
end
events = Events.new
p parser.add_listener(events).include?(events)
tree = parser.parse
p [tree.first, tree[1][2], tree[1][3], tree[1][4][2]]
parser.rewind
p parser.parse[1][2]
node = REXML::Light::Node.new(tree[1])
p [node.size, node.children.equal?(node), node.to_s]
def observe(name)
  result = yield
  p [name, result.class]
rescue NameError => error
  p [name, error.class, error.name]
end
observe(:each) { node.each { |child| p child.class } }
observe(:name) { node.name }
observe(:rename) { node.name = "label" }
observe(:parent) { node.parent }
observe(:link) { node.parent = nil }
observe(:local) { node.local_name }
observe(:rename_local) { node.local_name = "item" }
observe(:prefix) { node.prefix }
observe(:namespace) { node.namespace }
observe(:set_namespace) { node.namespace = "urn:example" }
observe(:read) { node["id"] }
observe(:write) { node["id"] = "b" }
observe(:match) { node =~ "." }
observe(:append) { node << "value" }
observe(:type) { node.node_type }
observe(:text) { node.text = "text" }
observe(:root) { node.root }
observe(:named) { node.has_name?("note") }
