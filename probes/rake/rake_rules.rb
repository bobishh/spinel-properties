# targets: Rake::Backtrace.collapse Rake::PrivateReader.included Rake::PrivateReader::ClassMethods#private_reader Rake::TaskManager#create_rule Rake::TaskManager#enhance_with_matching_rule Rake::TaskManager#generate_did_you_mean_suggestions Rake::TaskManager#generate_message_for_undefined_task Rake::TraceOutput#trace_on Rake::Task.create_rule
require "rake"
require "stringio"
a=Rake::Application.new
a.create_rule(/\.out$/=>".in") {}
Rake::Task.create_rule(/\.out$/=>".in") {}
p a.enhance_with_matching_rule("no.out")
a.define_task(Rake::Task,:demo)
p [a.generate_message_for_undefined_task("missing").include?("missing"),a.generate_did_you_mean_suggestions("dem").class]
out=StringIO.new
Object.new.extend(Rake::TraceOutput).trace_on(out,"hello")
p out.string
scope=Class.new
Rake::PrivateReader.included(scope)
scope.private_reader(:item)
p [scope.private_method_defined?(:item),Rake::Backtrace.collapse(["local:2"])]
