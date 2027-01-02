# targets: Psych.dump_stream Psych.load_stream Psych.safe_load_stream Psych.to_json
require "psych"
docs = Psych.dump_stream("a", 2, [true, nil])
p [:stream, docs, Psych.load_stream(docs), Psych.safe_load_stream(docs)]
p [:empty, Psych.load_stream(""), Psych.safe_load_stream("")]
p [:json, Psych.to_json({"a" => [1, nil, "a\nb"]})]
