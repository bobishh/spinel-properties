# targets: OpenStruct#__id__! OpenStruct#__send__! OpenStruct#class! OpenStruct#object_id! OpenStruct#itself! OpenStruct#method! OpenStruct#public_method! OpenStruct#public_send! OpenStruct#send! OpenStruct#singleton_class! OpenStruct#singleton_method! OpenStruct#singleton_methods! OpenStruct#define_singleton_method! OpenStruct#extend! OpenStruct#methods! OpenStruct#public_methods! OpenStruct#protected_methods! OpenStruct#private_methods!
require "ostruct"
module ExtraValue
  def extra
    :extra
  end
end
x = OpenStruct.new(class: :field, value: 4)
p [:identity, x.class, x.class!, x.__id__! == x.object_id!, x.itself!.equal?(x)]
x.extend!(ExtraValue)
x.define_singleton_method!(:double) { value * 2 }
p [:methods, x.methods!.include?(:extra), x.public_methods!.include?(:value), x.protected_methods!.include?(:value), x.private_methods!.include?(:value)]
p [:owner, x.singleton_methods!.include?(:double), x.singleton_method!(:double).owner == x.singleton_class!]
p [:send, x.__send__!(:extra), x.send!(:double), x.public_send!(:value), x.method!(:value).call, x.public_method!(:double).call]
