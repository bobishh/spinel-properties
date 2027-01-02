# targets: Date#wday Date#monday? Date#tuesday? Date#wednesday? Date#thursday? Date#friday? Date#saturday? Date#sunday? Date#deconstruct_keys
require "date"
7.times do |i|
  d = Date.new(2023, 12, 29) + i
  p [:weekday, d.wday, d.monday?, d.tuesday?, d.wednesday?, d.thursday?, d.friday?, d.saturday?, d.sunday?]
  p [:fields, d.deconstruct_keys([:day, :month, :year]), d.deconstruct_keys([:unknown])]
end
