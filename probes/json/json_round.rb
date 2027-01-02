# targets: JSON.[] JSON.fast_generate JSON.fast_unparse JSON.pretty_unparse JSON.unparse JSON.parse! JSON.load JSON.restore JSON.unsafe_load
require "json"
data = {"k" => ["é", false, nil, "a/b"]}
text = JSON[data]
p [:generate, text, JSON.fast_generate(data), JSON.unparse(data), JSON.fast_unparse(data), JSON.pretty_unparse(data)]
p [:parse, JSON[text], JSON.parse!(text, create_additions: false)]
options = {create_additions: false}
p [:local, JSON.load(text, nil, options), JSON.restore(text, nil, options), JSON.unsafe_load(text, nil, options)]
