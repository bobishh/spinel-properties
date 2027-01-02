# targets: Numeric#singleton_method_added
n = Numeric.new
begin
  def n.special
    3
  end
  p [:defined, n.special]
rescue TypeError => e
  p [:defined, e.class, n.respond_to?(:special)]
end
begin
  p [:missing, n.singleton_method_added(:absent)]
rescue NameError => e
  p [:missing, e.class]
end
