# targets: JSON.parser JSON.parser= JSON.state JSON.state= JSON.generator JSON.generator= JSON.create_id JSON.create_id= JSON._dump_default_options JSON._load_default_options JSON._unsafe_load_default_options JSON.dump_default_options JSON.dump_default_options= JSON.load_default_options JSON.load_default_options= JSON.unsafe_load_default_options JSON.unsafe_load_default_options=
require "json"
JSON.parser = JSON.parser
JSON.generator = JSON.generator
JSON.state = JSON.state
p [:providers, JSON.parser.name, JSON.state.name, JSON.generator.name]
p [:before, JSON.create_id]
JSON.create_id = "kind"
p [:id, JSON.create_id]
JSON.dump_default_options = JSON.dump_default_options.merge(ascii_only: true)
JSON.load_default_options = JSON.load_default_options.merge(create_additions: false)
JSON.unsafe_load_default_options = JSON.unsafe_load_default_options.merge(create_additions: false)
p [:settings, JSON._dump_default_options[:ascii_only], JSON._load_default_options[:create_additions], JSON._unsafe_load_default_options[:create_additions]]
