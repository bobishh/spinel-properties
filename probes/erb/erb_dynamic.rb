# targets: ERB#def_class ERB#def_module ERB#def_method ERB::DefMethod.def_erb_method
require "erb"
e = ERB.new("(<%= value %>)")
k = e.def_class(Object, "show(value)")
m = e.def_module("read(value)")
o = Object.new.extend(m)
p [:render, k.new.show(false), o.read("λ")]
e.def_method(k, "another(value)", "synthetic.erb")
p [:direct, k.new.another(nil)]
ERB::DefMethod.def_erb_method("render_fixture(value)", e)
p [:helper, Object.new.extend(ERB::DefMethod).render_fixture(4)]
begin
  o.read
rescue ArgumentError => err
  p [:arity, err.class]
end
