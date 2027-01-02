# targets: IRB.singleton_class::Canvas#draw IRB.singleton_class::Canvas#line IRB.singleton_class::RubyModel#init_ruby_model IRB.singleton_class::RubyModel#render_frame IRB.singleton_class::Vec#cross IRB.singleton_class::Vec#dot IRB.singleton_class::Vec#normalize IRB.singleton_class::Vec#sub IRB.singleton_class::Vec#x IRB.singleton_class::Vec#y IRB.singleton_class::Vec#z
require "irb"
require "irb/easter-egg"
owner=IRB.singleton_class
vec=owner.const_get(:Vec,false)
x=vec.new(1,0,0)
y=vec.new(0,1,0)
p [x.x,x.y,x.z,x.cross(y).z,x.dot(y),x.sub(y).y,x.normalize.x]
canvas=owner.const_get(:Canvas,false).new([6,12])
p canvas.draw { canvas.line([-1,0],[1,0]) }.lines.map(&:strip)
model=owner.const_get(:RubyModel,false).new
p model.init_ruby_model.size
[0,1].each do |index|
  count=0
  model.render_frame(index) { |a,b| count+=1 if a!=b }
  p count
end
