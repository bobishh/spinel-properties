class Element
  def to_str = "".b
end
p [Element.new].join.encoding.name
