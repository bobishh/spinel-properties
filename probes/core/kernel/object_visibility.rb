# targets: Kernel#methods Kernel#public_methods Kernel#private_methods Kernel#protected_methods
class AccessBase
  def parent_token; end
end
class AccessChild < AccessBase
  def visible_token; end
  protected
  def internal_token; end
  private
  def hidden_token; end
end
x = AccessChild.new
names = [:visible_token, :internal_token, :hidden_token, :parent_token]
[false, true].each do |inherit|
  p [:all, inherit, names & x.methods(inherit)]
  p [:access, names & x.public_methods(inherit), names & x.protected_methods(inherit), names & x.private_methods(inherit)]
end
