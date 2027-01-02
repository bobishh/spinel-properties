# targets: REXML::DTD::EntityDecl#to_s REXML::DTD::EntityDecl#write REXML::DTD::EntityDecl.parse_source REXML::DTD::NotationDecl#to_s REXML::DTD::NotationDecl#write REXML::DTD::NotationDecl.parse_source REXML::DTD::Parser.parse REXML::DTD::Parser.parse_helper REXML::QuickPath.attribute REXML::QuickPath.axe REXML::QuickPath.each REXML::QuickPath.filter REXML::QuickPath.first REXML::QuickPath.function REXML::QuickPath.match REXML::QuickPath.method_missing REXML::QuickPath.name REXML::QuickPath.parse_args REXML::QuickPath.predicate
require "rubygems"
require "rexml/document"
require "rexml/quickpath"
require "rexml/dtd/dtd"
path = REXML::QuickPath
root = REXML::Document.new("<top><part id='a'/><part id='b'/><other/></top>").root
parts = path.match(root,"part")
p [parts.size,path.first(root,"missing"),path.filter(parts.dup,"part").size,path.axe([root],"child","part").size]
path.each(root,"part") { |node| p node.attributes["id"] }
p [path.parse_args(parts,+")"),path.method_missing(:count,parts)]
[:predicate,:function,:attribute,:name].each do |operation|
  begin
    case operation
    when :predicate then path.predicate(parts,"[2]") # outcome: no_method_error
    when :function then path.function(parts,"last",+")") # outcome: no_method_error
    when :attribute then path.attribute("id") # outcome: no_method_error
    when :name then path.name # outcome: no_method_error
    end
  rescue NoMethodError => e
    raise unless [:pair=,:node].include?(e.name)
    p [operation,e.name]
  end
end
dtd = REXML::DTD
p [dtd::Parser.parse("").size,dtd::Parser.parse_helper("").size]
[[dtd::EntityDecl,'<!ENTITY color "red">'],[dtd::NotationDecl,'<!NOTATION note SYSTEM "sample">']].each do |type,src|
  decl = type.new(REXML::Source.new(src.dup))
  p decl.to_s
  output = +""
  decl.write(output,1)
  p output
  begin
    type.parse_source(REXML::Source.new(src.dup),[]) # outcome: name_error
  rescue NameError => e
    raise unless e.name == :PATTERN_RE
    p e.name
  end
end
