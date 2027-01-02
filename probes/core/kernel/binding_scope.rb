# targets: Kernel.binding Binding#clone Binding#dup Binding#local_variable_defined? Binding#local_variable_get Binding#local_variable_set Binding#local_variables Binding#receiver Binding#source_location Proc#binding
def capture(scope)
  b = Kernel.binding
  p [:scope, b.receiver.equal?(self), b.source_location.first == __FILE__, b.local_variables.include?(:scope)]
  f = proc { scope }
  p [:prior, b.local_variable_defined?(:extra), f.binding.local_variable_get(:scope)]
  copy = b.dup
  clone = b.clone
  p [:change, copy.local_variable_set(:scope, 5), clone.local_variable_get(:scope), f.call]
  p [:extra, copy.local_variable_set(:extra, nil), b.local_variable_defined?(:extra), copy.local_variable_defined?(:extra)]
  begin
    b.local_variable_get(:missing)
  rescue NameError => e
    p [:missing, e.class, e.name]
  end
end
capture(2)
