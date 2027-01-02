# targets: Module#alias_method Module#define_method Module#remove_method Module#undef_method Module#undefined_instance_methods
class AliasRoot
  def token
    :base
  end
end
class AliasLeaf < AliasRoot
end
x = AliasLeaf.new
n = 3
p [:add, AliasLeaf.define_method(:token) { n }, x.token]
p [:alias, AliasLeaf.alias_method(:saved, "token"), x.saved]
AliasLeaf.define_method(:token) { n * 2 }
p [:replaced, x.saved, x.token]
p [:removed, AliasLeaf.remove_method(:token), x.token]
p [:undefined, AliasLeaf.undef_method(:token), x.respond_to?(:token), AliasLeaf.undefined_instance_methods, x.saved]
begin
  AliasLeaf.remove_method(:token)
rescue NameError => e
  p [:missing, e.class]
end
