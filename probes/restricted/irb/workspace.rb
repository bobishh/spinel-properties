# targets: IRB.irb
require "irb"
IRB.conf[:MAIN_CONTEXT]=Struct.new(:irb).new(Object.new)
require "irb/ext/multi-irb"
class Unbindable
  undef_method :instance_eval
end
begin
  IRB.irb(nil,binding,Unbindable.new)
rescue NoMethodError => e
  p e.name
end
