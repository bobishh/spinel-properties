class OtherStore
  attr_accessor :a, :b
end
def warmup
  other = OtherStore.new
  other.a = [5]
  other.a.prepend(:foo)
end
warmup
