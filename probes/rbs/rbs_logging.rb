# targets: RBS.logger_output= RBS.logger_level= RBS.print_warning RBS.logger_output RBS.logger_level RBS.logger RBS::Factory#type_name
require "rbs"
require "stringio"
out = StringIO.new
RBS.logger_output = out
RBS.logger_level = Logger::WARN
2.times { RBS.print_warning { "fixture warning" } }
p [:once,RBS.logger_output.equal?(out),RBS.logger_level,RBS.logger.level,out.string.scan("fixture warning").size]
factory = RBS::Factory.new
["A::Box","::A::Box","name"].each { |name| p [:name,factory.type_name(name).to_s] }
begin
  factory.type_name("")
rescue RuntimeError => e
  p [:empty,e.class]
end
