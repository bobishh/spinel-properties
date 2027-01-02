# targets: Psych.add_builtin_type Psych.add_domain_type Psych.add_tag Psych.config Psych.domain_types Psych.domain_types= Psych.dump_tags Psych.dump_tags= Psych.load_tags Psych.load_tags= Psych.remove_type Object.yaml_tag
require "yaml"
class Packet
end
class Label
end
Psych.domain_types = {}
Psych.dump_tags = {}
Psych.load_tags = {}
Psych.add_tag("!packet", Packet)
Label.yaml_tag("!label")
p [:tags, Psych.load_tags["!packet"], Psych.dump_tags[Label], Psych.config.equal?(Psych.config)]
Psych.add_builtin_type("upper") { |tag, value| value.upcase }
Psych.add_domain_type("example.org,2021", "note") { |tag, value| [tag, value] }
p [:registered, Psych.domain_types.keys.sort, Psych.load("!!upper abc")]
p [:domain, Psych.load("!<tag:example.org,2021:note> abc")]
Psych.remove_type("tag:yaml.org,2002:upper")
p [:removed, Psych.domain_types.keys.sort, Psych.remove_type("missing")]
