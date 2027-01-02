# targets: OptionParser::Switch::NoArgument#parse OptionParser::Switch::NoArgument#pretty_head OptionParser::Switch::RequiredArgument#parse OptionParser::Switch::RequiredArgument#pretty_head OptionParser::Switch::OptionalArgument#parse OptionParser::Switch::OptionalArgument#pretty_head OptionParser::Switch::PlacedArgument#parse OptionParser::Switch::PlacedArgument#pretty_head
require "optparse"
o = OptionParser.new
["--verbose","--name=X","--color[=X]","--item [X]"].each do |spec|
  s = o.make_switch([spec]).first
  [[],["tail"],["-x"]].each do |args|
    begin
      result = s.parse(nil,args) { |error, arg| raise error, arg }
      p [:value, s.pretty_head, result, args]
    rescue OptionParser::ParseError => e
      p [:error, s.pretty_head, e.class]
    end
  end
end
