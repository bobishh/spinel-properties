# targets: DateTime.civil DateTime#hour DateTime#min DateTime#minute DateTime#sec DateTime#second DateTime#sec_fraction DateTime#second_fraction DateTime#zone DateTime#deconstruct_keys
require "date"
["-04:00", "+00:00", "+05:45"].each do |zone|
  d = DateTime.civil(2024, 2, 29, 23, 59, Rational(475, 8), zone)
  p [:clock, d.hour, d.min, d.minute, d.sec, d.second, d.sec_fraction, d.second_fraction, d.zone]
  p [:fields, d.deconstruct_keys([:year, :hour, :sec_fraction, :zone]), d.deconstruct_keys([:unknown])]
end
