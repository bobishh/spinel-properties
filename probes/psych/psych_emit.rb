# targets: Psych::Emitter#alias Psych::Emitter#canonical Psych::Emitter#canonical= Psych::Emitter#end_document Psych::Emitter#end_mapping Psych::Emitter#end_sequence Psych::Emitter#end_stream Psych::Emitter#indentation Psych::Emitter#indentation= Psych::Emitter#line_width Psych::Emitter#line_width= Psych::Emitter#scalar Psych::Emitter#start_document Psych::Emitter#start_mapping Psych::Emitter#start_sequence Psych::Emitter#start_stream Psych::Handler::DumperOptions#canonical Psych::Handler::DumperOptions#canonical= Psych::Handler::DumperOptions#indentation Psych::Handler::DumperOptions#indentation= Psych::Handler::DumperOptions#line_width Psych::Handler::DumperOptions#line_width=
require "psych"
require "stringio"
options = Psych::Handler::DumperOptions.new
p [:defaults, options.indentation, options.canonical, options.line_width]
options.indentation = 3
options.canonical = true
options.line_width = 40
p [:options, options.indentation, options.canonical, options.line_width]
io = StringIO.new
h = Psych::Emitter.new(io, options)
p [:initial, h.indentation, h.canonical, h.line_width]
h.indentation = 4
h.canonical = false
h.line_width = 60
p [:current, h.indentation, h.canonical, h.line_width]
h.start_stream(Psych::Parser::UTF8)
h.start_document([], [], false)
h.start_mapping(nil, nil, true, 1)
h.scalar("items", nil, nil, true, false, 1)
h.start_sequence(nil, nil, true, 2)
h.scalar("24", "n", nil, true, false, 1)
h.alias("n")
h.end_sequence
h.end_mapping
h.end_document(true)
h.end_stream
p [:output, io.string, Psych.safe_load(io.string, aliases: true)]
