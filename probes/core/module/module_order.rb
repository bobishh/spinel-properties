# targets: Module#< Module#<= Module#<=> Module#== Module#=== Module#> Module#>= Module#include? Module#included_modules Module#include Module#prepend
module OrderedMixin
  def token
    [:mix, super]
  end
end
class OrderRoot
  def token
    :base
  end
end
class OrderChild < OrderRoot
  def token
    [:child, super]
  end
end
OrderChild.include(OrderedMixin)
p [:include, OrderChild.new.token, OrderChild.include?(OrderedMixin)]
OrderChild.prepend(OrderedMixin)
p [:prepend, OrderChild.new.token, OrderChild.included_modules.count(OrderedMixin)]
[OrderRoot, OrderChild, OrderedMixin, String].each do |mod|
  p [mod, OrderChild < mod, OrderChild <= mod, OrderChild <=> mod, OrderChild == mod, mod === OrderChild.new, OrderChild > mod, OrderChild >= mod]
end
