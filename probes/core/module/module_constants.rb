# targets: Module#const_missing Module#const_set Module#const_source_location Module#constants Module#private_constant Module#public_constant Module#deprecate_constant
module TokenConstants
end
c = TokenConstants
p [:empty, c.constants(false), c.const_source_location(:Token)]
p [:set, c.const_set(:Token, false), c.constants(false), c.const_source_location("Token").first == __FILE__]
p [:private, c.private_constant(:Token), c.constants(false), c.const_defined?(:Token)]
p [:public, c.public_constant(:Token), c.constants(false), c::Token]
p [:deprecate, c.deprecate_constant(:Token)]
begin
  c.const_missing(:Absent)
rescue NameError => e
  p [:missing, e.class, e.name]
end
