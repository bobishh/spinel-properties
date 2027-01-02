# targets: Psych.load Psych.safe_load Psych.unsafe_load Psych.dump Psych.safe_dump Object#to_yaml
require "psych"
value = {"k" => [1, "false", nil, true], "x" => "a\nb"}
yaml = Psych.dump(value)
p [:dump, yaml, value.to_yaml == yaml, Psych.safe_dump(value)]
p [:read, Psych.load(yaml), Psych.safe_load(yaml), Psych.unsafe_load(yaml)]
p [:empty, Psych.load(""), Psych.safe_load("", fallback: :empty)]
begin
  p [:malformed, Psych.safe_load("a: [")]
rescue Psych::SyntaxError => e
  p [:malformed, e.class]
end
begin
  p [:alias, Psych.safe_load("[&v 1, *v]")]
rescue Psych::BadAlias => e
  p [:alias, e.class]
end
