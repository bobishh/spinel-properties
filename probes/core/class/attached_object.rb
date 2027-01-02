# targets: Class#attached_object
x = Object.new
p [:attached, x.singleton_class.attached_object.equal?(x), String.singleton_class.attached_object == String]
begin
  String.attached_object
rescue TypeError => e
  p [:ordinary, e.class]
end
