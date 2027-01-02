# targets: Date::Infinity#+@ Date::Infinity#-@ Date::Infinity#<=> Date::Infinity#abs Date::Infinity#coerce Date::Infinity#finite? Date::Infinity#infinite? Date::Infinity#nan? Date::Infinity#to_f Date::Infinity#zero?
require "csv"
[-1, 0, 1].each do |sign|
  v = Date::Infinity.new(sign)
  p [:flags, sign, v.finite?, v.infinite?, v.nan?, v.zero?]
  p [:ops, (+v).to_f, (-v).to_f, v.abs.to_f, v <=> 0, v.coerce(3).map(&:to_f)]
end
