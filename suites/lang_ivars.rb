class ValueBox
  attr_reader :items

  def initialize(n)
    @items = [n]
  end

  def initialize_copy(other)
    super
    @items = other.items.dup
    @items << :copied
  end

  def ==(other)
    other.is_a?(ValueBox) && @items == other.items
  end
end

def run_request(fields)
  family, op = fields[0], fields[1]
  a, b = fields[2].to_i, fields[3].to_i
  item = ValueBox.new(a)
  case family
  when "ivar_presence"
    case op
    when "nil" then item.instance_variable_set(:@extra, nil)
    when "false" then item.instance_variable_set(:@extra, false)
    when "value" then item.instance_variable_set(:@extra, b)
    end
    [item.instance_variable_defined?(:@extra), item.instance_variable_get(:@extra), item.items]
  when "ivar_remove"
    before = item.instance_variables.include?(:@items)
    value = item.remove_instance_variable(:@items)
    begin
      item.remove_instance_variable(:@items)
    rescue NameError => e
      [before, value, item.instance_variables.include?(:@items), e.name]
    end
  when "frozen_ivar"
    item.freeze
    begin
      item.instance_variable_set(op == "present" ? :@items : :@new, b)
    rescue FrozenError => e
      [e.receiver.equal?(item), item.items, item.instance_variable_defined?(:@new)]
    end
  when "allocate_init"
    raw = ValueBox.allocate
    [item.items, raw.instance_variable_defined?(:@items), raw.items]
  when "copy_hooks"
    copy = op == "clone" ? item.clone : item.dup
    copy.items << b
    [item.items, copy.items, copy.items.equal?(item.items)]
  when "object_compare"
    other = op == "same" ? item.itself : ValueBox.new(op == "equal" ? a : b)
    [item == other, item === other, item.equal?(other), item.items, other.items]
  end
end
