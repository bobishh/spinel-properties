# targets: REXML::Functions.boolean REXML::Functions.ceiling REXML::Functions.compare_language REXML::Functions.concat REXML::Functions.contains REXML::Functions.context= REXML::Functions.count REXML::Functions.false REXML::Functions.floor REXML::Functions.get_namespace REXML::Functions.id REXML::Functions.lang REXML::Functions.last REXML::Functions.local_name REXML::Functions.name REXML::Functions.namespace_context REXML::Functions.namespace_context= REXML::Functions.namespace_uri REXML::Functions.normalize_space REXML::Functions.not REXML::Functions.number REXML::Functions.position REXML::Functions.processing_instruction REXML::Functions.round REXML::Functions.send REXML::Functions.starts_with REXML::Functions.string REXML::Functions.string_length REXML::Functions.string_value REXML::Functions.substring REXML::Functions.substring_after REXML::Functions.substring_before REXML::Functions.sum REXML::Functions.text REXML::Functions.translate REXML::Functions.true REXML::Functions.variables REXML::Functions.variables=
require "rexml/document"
f = REXML::Functions
r = REXML::Document.new("<r xml:lang='en-US'><a>2</a><a>3</a></r>").root
nodes = r.elements.to_a
f.context = {node: nodes.first, index: 1, size: nodes.length}
f.variables = {"n"=>1}
f.namespace_context = {}
p [:context, f.variables, f.namespace_context, f.last, f.position, f.text, f.count(nodes)]
p [:names, f.name, f.namespace_uri, f.local_name, f.get_namespace(nodes) { |n| n.name }, f.id("missing")]
p [:lang, f.lang("en"), f.compare_language("fr", "en-US"), f.processing_instruction(r)]
p [:logic, f.true, f.false, f.not(true), f.boolean([]), f.boolean([1]), f.send(:count, nodes)]
p [:numeric, f.number("bad"), f.ceiling(-1.2), f.floor(-1.2), f.round(1.5), f.sum(nodes)]
p [:string, f.string_value(r), f.string(false), f.string_length("é"), f.normalize_space(" x   y "), f.concat("a", 1)]
p [:find, f.starts_with("abc","a"), f.contains("abc", "d"), f.translate("abc","ac","A")]
p [:slice, f.substring("abcd", 2, 2), f.substring_after("x-y","-"), f.substring_before("abc","z")]
