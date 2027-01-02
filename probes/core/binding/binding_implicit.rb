# targets: Binding#implicit_parameters Binding#implicit_parameter_get Binding#implicit_parameter_defined?
pair = proc { [_2, binding] }.call(:a, :b).last
single = proc { [it, binding] }.call(false).last
[pair, single, binding].each do |b|
  p [:names, b.implicit_parameters, b.implicit_parameter_defined?(:_3)]
  b.implicit_parameters.each { |n| p [n, b.implicit_parameter_get(n)] }
  begin
    b.implicit_parameter_get(:_3)
  rescue NameError => e
    p [:absent, e.class]
  end
end
