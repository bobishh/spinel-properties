# targets: Psych.singleton_class::Config#domain_types Psych.singleton_class::Config#domain_types= Psych.singleton_class::Config#dump_tags Psych.singleton_class::Config#dump_tags= Psych.singleton_class::Config#load_tags Psych.singleton_class::Config#load_tags=
require "psych"
config = Psych.config.class.new
p [config.domain_types, config.dump_tags, config.load_tags]
config.domain_types = {"example.org" => "x"}
config.dump_tags = {String => "text"}
config.load_tags = {"text" => "String"}
p [config.domain_types, config.dump_tags, config.load_tags]
