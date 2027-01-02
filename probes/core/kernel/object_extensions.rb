# targets: Kernel#define_singleton_method Kernel#extend Kernel#singleton_class Kernel#singleton_method Kernel#singleton_methods Module#singleton_class?
module SampleExtension
  def plus(x)
    x + 1
  end
end
x = Object.new
y = Object.new
p [:base, x.singleton_methods(false), x.singleton_class.singleton_class?, Object.singleton_class?]
p [:extend, x.extend(SampleExtension).equal?(x), x.plus(4), y.respond_to?(:plus)]
p [:define, x.define_singleton_method(:plus) { |v| v + 3 }, x.singleton_methods(false)]
p [:new, x.plus(4), x.singleton_method(:plus).owner == x.singleton_class]
x.freeze
begin
  x.define_singleton_method(:extra) { 2 }
rescue FrozenError => e
  p [:frozen, e.class, x.respond_to?(:extra)]
end
