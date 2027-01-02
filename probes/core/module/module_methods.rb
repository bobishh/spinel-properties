# targets: Module#instance_methods Module#method_defined? Module#private_method_defined? Module#protected_instance_methods Module#protected_method_defined? Module#public_instance_method Module#public_instance_methods Module#public_method_defined?
class VisibilityBase
  def parent_token; end
end
class VisibilityChild < VisibilityBase
  def visible_token; end
  protected
  def protected_token; end
  private
  def hidden_token; end
end
c = VisibilityChild
names = [:visible_token, :protected_token, :hidden_token, :parent_token, :missing_token]
p [:sets, names & c.instance_methods(false), names & c.public_instance_methods(true), names & c.protected_instance_methods(false)]
names.each do |n|
  p [n, c.method_defined?(n), c.public_method_defined?(n, false), c.protected_method_defined?(n), c.private_method_defined?(n)]
  begin
    p [:owner, c.public_instance_method(n).owner]
  rescue NameError => e
    p [:inaccessible, e.class]
  end
end
