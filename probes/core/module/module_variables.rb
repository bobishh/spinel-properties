# targets: Module#class_variable_defined? Module#class_variables Module#remove_class_variable
class SharedValue
  @@item = 4
end
class DerivedValue < SharedValue
  @@other = false
end
c = DerivedValue
p [:inherit, c.class_variables.sort, c.class_variables(false), c.class_variable_defined?(:@@item)]
p [:removed, c.remove_class_variable(:@@other), c.class_variable_defined?(:@@other)]
begin
  c.remove_class_variable(:@@item)
rescue NameError => e
  p [:inherited, e.class, c.class_variable_defined?(:@@item)]
end
