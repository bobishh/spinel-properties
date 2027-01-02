# targets: Kernel.Array Kernel.Hash Kernel.String
class ConvertProbe
  def to_ary
    nil
  end
  def to_a
    [:fallback]
  end
  def to_hash
    4
  end
  def to_str
    "text"
  end
end
x = ConvertProbe.new
p [:nil, Kernel.Array(nil), Kernel.Hash(nil), Kernel.String(nil)]
p [:values, Kernel.Array(x), Kernel.Hash([]), Kernel.String(x)]
begin
  Kernel.Hash(x)
rescue TypeError => e
  p [:wrong, e.class]
end
