# targets: Method#box
class ExampleBox
  def token
    :token
  end
end
m = ExampleBox.new.method(:token)
p [:box, m.box.class, m.box.equal?(m.dup.box), m.box.equal?("a".method(:size).box)]
