# targets: RSS::Utils.element_initialize_arguments? RSS::Utils.get_file_and_line_from_caller RSS::Utils.new_with_value_if_need RSS::Utils.to_class_name RSS::Utils::CSV.parse RSS::Utils::YesOther.parse RSS::Utils::ExplicitCleanOther.parse RSS::ITunesItemModel::ITunesDuration.construct RSS::ITunesItemModel::ITunesDuration.parse
require "rss"
p [:name, RSS::Utils.to_class_name("a-b_c"), RSS::Utils.get_file_and_line_from_caller(0).last.class]
p [:init, RSS::Utils.element_initialize_arguments?([]), RSS::Utils.element_initialize_arguments?([true, {}])]
title = RSS::DublinCoreModel::DublinCoreTitle
value = RSS::Utils.new_with_value_if_need(title, "ok")
p [:init, value.value, RSS::Utils.new_with_value_if_need(title, value).equal?(value)]
["yes", "No", "explicit", "clean", ""].each do |text|
  p [text, RSS::Utils::YesOther.parse(text), RSS::Utils::ExplicitCleanOther.parse(text)]
end
p [:csv, RSS::Utils::CSV.parse("a, b, , c,")]
d = RSS::ITunesItemModel::ITunesDuration
p [:duration, d.construct(0, 2, 3), d.parse("01:02:03", true)]
begin
  d.parse("bad", true)
rescue ArgumentError => e
  p [:invalid, e.class]
end
