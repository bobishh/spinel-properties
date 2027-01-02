# targets: XMP#puts XMP::StringInputMethod#encoding XMP::StringInputMethod#eof? XMP::StringInputMethod#gets XMP::StringInputMethod#puts
require "irb"
require "irb/xmp"
input=XMP::StringInputMethod.new
input.puts("1+1\n2*3")
p [input.eof?,input.encoding.name,input.gets,input.gets,input.eof?]
demo=XMP.allocate
demo.instance_variable_set(:@io,input)
controller=Struct.new(:context).new(Struct.new(:ignore_sigint).new(false))
def controller.eval_input
  :called
end
demo.instance_variable_set(:@irb,controller)
p [demo.puts("4"),input.gets]
