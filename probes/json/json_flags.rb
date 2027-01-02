# targets: JSON::Ext::Generator::State#allow_nan= JSON::Ext::Generator::State#allow_nan? JSON::Ext::Generator::State#as_json JSON::Ext::Generator::State#as_json= JSON::Ext::Generator::State#ascii_only= JSON::Ext::Generator::State#ascii_only? JSON::Ext::Generator::State#buffer_initial_length JSON::Ext::Generator::State#buffer_initial_length= JSON::Ext::Generator::State#check_circular? JSON::Ext::Generator::State#configure JSON::Ext::Generator::State#depth JSON::Ext::Generator::State#depth= JSON::Ext::Generator::State#escape_slash JSON::Ext::Generator::State#escape_slash= JSON::Ext::Generator::State#escape_slash? JSON::Ext::Generator::State#max_nesting JSON::Ext::Generator::State#max_nesting= JSON::Ext::Generator::State#script_safe JSON::Ext::Generator::State#script_safe= JSON::Ext::Generator::State#script_safe? JSON::Ext::Generator::State#strict JSON::Ext::Generator::State#strict= JSON::Ext::Generator::State#strict?
require "json"
s = JSON::Ext::Generator::State.new
s.configure(indent: "")
s.allow_nan = false
s.as_json = proc { |obj| obj.class.name }
s.ascii_only = true
s.buffer_initial_length = 64
s.depth = 0
s.max_nesting = 1
s.strict = true
s.escape_slash = true
p [:settings, s.allow_nan?, s.as_json.class, s.ascii_only?, s.buffer_initial_length, s.depth, s.max_nesting, s.check_circular?]
p [:escape, s.escape_slash, s.escape_slash?, s.strict, s.strict?, s.generate(["é/"])]
s.script_safe = false
p [:script, s.script_safe, s.script_safe?, s.generate(["é/"])]
begin
  s.generate([[1]])
rescue JSON::NestingError => e
  p [:depth, e.class]
end
