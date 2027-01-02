# targets: Module#private_class_method Module#public_class_method
class AccessSample
  def self.resolve
    :yes
  end
end
p [:public, AccessSample.resolve, AccessSample.private_class_method(:resolve)]
begin
  AccessSample.resolve
rescue NoMethodError => e
  p [:private, e.class, AccessSample.respond_to?(:resolve, true)]
end
p [:restored, AccessSample.public_class_method("resolve"), AccessSample.resolve]
