# targets: Bundler::CurrentRuby#maglev? Bundler::CurrentRuby#maglev_18? Bundler::CurrentRuby#maglev_19? Bundler::CurrentRuby#maglev_1? Bundler::CurrentRuby#maglev_20? Bundler::CurrentRuby#maglev_21? Bundler::CurrentRuby#maglev_22? Bundler::CurrentRuby#maglev_23? Bundler::CurrentRuby#maglev_24? Bundler::CurrentRuby#maglev_25? Bundler::CurrentRuby#maglev_26? Bundler::CurrentRuby#maglev_27? Bundler::CurrentRuby#maglev_2? Bundler::CurrentRuby#maglev_30? Bundler::CurrentRuby#maglev_31? Bundler::CurrentRuby#maglev_32? Bundler::CurrentRuby#maglev_33? Bundler::CurrentRuby#maglev_34? Bundler::CurrentRuby#maglev_3? Bundler::CurrentRuby#maglev_40? Bundler::CurrentRuby#maglev_41? Bundler::CurrentRuby#maglev_4?
require "bundler"
platform = Bundler::CurrentRuby.new
begin
  p [:maglev?, platform.maglev?]
rescue StandardError => e
  p [:maglev?, e.class]
end
begin
  p [:maglev_18?, platform.maglev_18?]
rescue StandardError => e
  p [:maglev_18?, e.class]
end
begin
  p [:maglev_19?, platform.maglev_19?]
rescue StandardError => e
  p [:maglev_19?, e.class]
end
begin
  p [:maglev_1?, platform.maglev_1?]
rescue StandardError => e
  p [:maglev_1?, e.class]
end
begin
  p [:maglev_20?, platform.maglev_20?]
rescue StandardError => e
  p [:maglev_20?, e.class]
end
begin
  p [:maglev_21?, platform.maglev_21?]
rescue StandardError => e
  p [:maglev_21?, e.class]
end
begin
  p [:maglev_22?, platform.maglev_22?]
rescue StandardError => e
  p [:maglev_22?, e.class]
end
begin
  p [:maglev_23?, platform.maglev_23?]
rescue StandardError => e
  p [:maglev_23?, e.class]
end
begin
  p [:maglev_24?, platform.maglev_24?]
rescue StandardError => e
  p [:maglev_24?, e.class]
end
begin
  p [:maglev_25?, platform.maglev_25?]
rescue StandardError => e
  p [:maglev_25?, e.class]
end
begin
  p [:maglev_26?, platform.maglev_26?]
rescue StandardError => e
  p [:maglev_26?, e.class]
end
begin
  p [:maglev_27?, platform.maglev_27?]
rescue StandardError => e
  p [:maglev_27?, e.class]
end
begin
  p [:maglev_2?, platform.maglev_2?]
rescue StandardError => e
  p [:maglev_2?, e.class]
end
begin
  p [:maglev_30?, platform.maglev_30?]
rescue StandardError => e
  p [:maglev_30?, e.class]
end
begin
  p [:maglev_31?, platform.maglev_31?]
rescue StandardError => e
  p [:maglev_31?, e.class]
end
begin
  p [:maglev_32?, platform.maglev_32?]
rescue StandardError => e
  p [:maglev_32?, e.class]
end
begin
  p [:maglev_33?, platform.maglev_33?]
rescue StandardError => e
  p [:maglev_33?, e.class]
end
begin
  p [:maglev_34?, platform.maglev_34?]
rescue StandardError => e
  p [:maglev_34?, e.class]
end
begin
  p [:maglev_3?, platform.maglev_3?]
rescue StandardError => e
  p [:maglev_3?, e.class]
end
begin
  p [:maglev_40?, platform.maglev_40?]
rescue StandardError => e
  p [:maglev_40?, e.class]
end
begin
  p [:maglev_41?, platform.maglev_41?]
rescue StandardError => e
  p [:maglev_41?, e.class]
end
begin
  p [:maglev_4?, platform.maglev_4?]
rescue StandardError => e
  p [:maglev_4?, e.class]
end
