# targets: DidYouMean::ClassNameChecker#class_name DidYouMean::ClassNameChecker#class_names DidYouMean::ClassNameChecker#corrections DidYouMean::ClassNameChecker#scopes DidYouMean::MethodNameChecker#corrections DidYouMean::MethodNameChecker#method_name DidYouMean::MethodNameChecker#method_names DidYouMean::MethodNameChecker#names_to_exclude DidYouMean::MethodNameChecker#receiver DidYouMean::VariableNameChecker#corrections DidYouMean::VariableNameChecker#cvar_names DidYouMean::VariableNameChecker#ivar_names DidYouMean::VariableNameChecker#lvar_names DidYouMean::VariableNameChecker#method_names DidYouMean::VariableNameChecker#name
require "did_you_mean"
module Shelf
  GreenApple = 1
end
begin
  Shelf::GrenApple
rescue NameError => e
  c = DidYouMean::ClassNameChecker.new(e)
  p [:constant, c.class_name, c.class_names.include?("GreenApple"), c.scopes.include?(Shelf), c.corrections]
end
begin
  "a".upcse
rescue NoMethodError => e
  c = DidYouMean::MethodNameChecker.new(e)
  p [:method, c.method_name, c.receiver, c.method_names.include?(:upcase), c.names_to_exclude.include?(:upcase), c.corrections]
end
begin
  selected_item = 2
  selected_itm
rescue NameError => e
  c = DidYouMean::VariableNameChecker.new(e)
  p [:variable, c.name, c.lvar_names.include?(:selected_item), c.ivar_names.include?(:@missing), c.cvar_names.include?(:@@missing), c.method_names.include?(:to_s), c.corrections]
end
