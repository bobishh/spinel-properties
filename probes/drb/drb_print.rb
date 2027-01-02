# targets: DRb::DRbObject#pretty_print DRb::DRbObject#pretty_print_cycle
require "drb"

class LocalPrinter
  def pp_object(obj)
    p [:object, obj.__drburi, obj.__drbref]
  end

  def object_address_group(obj)
    p [:group, obj.__drburi]
    yield
  end

  def breakable
    p :break
  end

  def text(value)
    p [:text, value]
  end
end

proxy = DRb::DRbObject.new_with("memory:item", 17)
printer = LocalPrinter.new
proxy.pretty_print(printer)
proxy.pretty_print_cycle(printer)
