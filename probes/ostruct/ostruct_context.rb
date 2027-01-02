# targets: OpenStruct#instance_eval! OpenStruct#instance_exec! OpenStruct#instance_variable_get! OpenStruct#instance_variable_set! OpenStruct#instance_variables! OpenStruct#remove_instance_variable! OpenStruct#tap! OpenStruct#then! OpenStruct#yield_self! OpenStruct#to_enum! OpenStruct#enum_for! OpenStruct#display!
require "ostruct"
require "stringio"
x = OpenStruct.new(value: 2)
x.instance_variable_set!(:@extra, 4)
p [:scope, x.instance_eval! { @extra }, x.instance_exec!(3) { |n| value * n }, x.instance_variable_get!(:@extra)]
p [:remove, x.instance_variables!.include?(:@extra), x.remove_instance_variable!(:@extra), x.instance_variable_get!(:@extra)]
p [:block, x.tap! { nil }.equal?(x), x.then! { false }, x.yield_self! { |y| y.value }]
p [:enum, x.to_enum!(:each_pair).to_a, x.enum_for!(:each_pair).to_a]
sink = StringIO.new
x.display!(sink)
p [:out, sink.string]
