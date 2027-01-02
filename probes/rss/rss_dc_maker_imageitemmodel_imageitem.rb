# targets: RSS::Maker::ImageItemModel::ImageItemBase#dc_contributor RSS::Maker::ImageItemModel::ImageItemBase#dc_contributor= RSS::Maker::ImageItemModel::ImageItemBase#dc_contributors RSS::Maker::ImageItemModel::ImageItemBase#dc_coverage RSS::Maker::ImageItemModel::ImageItemBase#dc_coverage= RSS::Maker::ImageItemModel::ImageItemBase#dc_coverages RSS::Maker::ImageItemModel::ImageItemBase#dc_creator RSS::Maker::ImageItemModel::ImageItemBase#dc_creator= RSS::Maker::ImageItemModel::ImageItemBase#dc_creators RSS::Maker::ImageItemModel::ImageItemBase#dc_date RSS::Maker::ImageItemModel::ImageItemBase#dc_date= RSS::Maker::ImageItemModel::ImageItemBase#dc_dates RSS::Maker::ImageItemModel::ImageItemBase#dc_description RSS::Maker::ImageItemModel::ImageItemBase#dc_description= RSS::Maker::ImageItemModel::ImageItemBase#dc_descriptions RSS::Maker::ImageItemModel::ImageItemBase#dc_format RSS::Maker::ImageItemModel::ImageItemBase#dc_format= RSS::Maker::ImageItemModel::ImageItemBase#dc_formats RSS::Maker::ImageItemModel::ImageItemBase#dc_identifier RSS::Maker::ImageItemModel::ImageItemBase#dc_identifier= RSS::Maker::ImageItemModel::ImageItemBase#dc_identifiers RSS::Maker::ImageItemModel::ImageItemBase#dc_language RSS::Maker::ImageItemModel::ImageItemBase#dc_language= RSS::Maker::ImageItemModel::ImageItemBase#dc_languages RSS::Maker::ImageItemModel::ImageItemBase#dc_publisher RSS::Maker::ImageItemModel::ImageItemBase#dc_publisher= RSS::Maker::ImageItemModel::ImageItemBase#dc_publishers RSS::Maker::ImageItemModel::ImageItemBase#dc_relation RSS::Maker::ImageItemModel::ImageItemBase#dc_relation= RSS::Maker::ImageItemModel::ImageItemBase#dc_relations RSS::Maker::ImageItemModel::ImageItemBase#dc_rights RSS::Maker::ImageItemModel::ImageItemBase#dc_rights= RSS::Maker::ImageItemModel::ImageItemBase#dc_rights_list RSS::Maker::ImageItemModel::ImageItemBase#dc_rightses RSS::Maker::ImageItemModel::ImageItemBase#dc_source RSS::Maker::ImageItemModel::ImageItemBase#dc_source= RSS::Maker::ImageItemModel::ImageItemBase#dc_sources RSS::Maker::ImageItemModel::ImageItemBase#dc_subject RSS::Maker::ImageItemModel::ImageItemBase#dc_subject= RSS::Maker::ImageItemModel::ImageItemBase#dc_subjects RSS::Maker::ImageItemModel::ImageItemBase#dc_title RSS::Maker::ImageItemModel::ImageItemBase#dc_title= RSS::Maker::ImageItemModel::ImageItemBase#dc_titles RSS::Maker::ImageItemModel::ImageItemBase#dc_type RSS::Maker::ImageItemModel::ImageItemBase#dc_type= RSS::Maker::ImageItemModel::ImageItemBase#dc_types RSS::Maker::ImageItemModel::ImageItemBase#new_dc_contributor RSS::Maker::ImageItemModel::ImageItemBase#new_dc_coverage RSS::Maker::ImageItemModel::ImageItemBase#new_dc_creator RSS::Maker::ImageItemModel::ImageItemBase#new_dc_date RSS::Maker::ImageItemModel::ImageItemBase#new_dc_description RSS::Maker::ImageItemModel::ImageItemBase#new_dc_format RSS::Maker::ImageItemModel::ImageItemBase#new_dc_identifier RSS::Maker::ImageItemModel::ImageItemBase#new_dc_language RSS::Maker::ImageItemModel::ImageItemBase#new_dc_publisher RSS::Maker::ImageItemModel::ImageItemBase#new_dc_relation RSS::Maker::ImageItemModel::ImageItemBase#new_dc_rights RSS::Maker::ImageItemModel::ImageItemBase#new_dc_source RSS::Maker::ImageItemModel::ImageItemBase#new_dc_subject RSS::Maker::ImageItemModel::ImageItemBase#new_dc_title RSS::Maker::ImageItemModel::ImageItemBase#new_dc_type
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item::ImageItem.new(maker)
p [:title, x.dc_title, x.dc_titles.size]
x.dc_title = "first <title> &"
p [:set, x.dc_title, x.dc_titles.first.value]
x.new_dc_title("second λ")
p [:append, x.dc_title, x.dc_titles.size, x.dc_titles.last.value]
p [:description, x.dc_description, x.dc_descriptions.size]
x.dc_description = "first <description> &"
p [:set, x.dc_description, x.dc_descriptions.first.value]
x.new_dc_description("second λ")
p [:append, x.dc_description, x.dc_descriptions.size, x.dc_descriptions.last.value]
p [:creator, x.dc_creator, x.dc_creators.size]
x.dc_creator = "first <creator> &"
p [:set, x.dc_creator, x.dc_creators.first.value]
x.new_dc_creator("second λ")
p [:append, x.dc_creator, x.dc_creators.size, x.dc_creators.last.value]
p [:subject, x.dc_subject, x.dc_subjects.size]
x.dc_subject = "first <subject> &"
p [:set, x.dc_subject, x.dc_subjects.first.value]
x.new_dc_subject("second λ")
p [:append, x.dc_subject, x.dc_subjects.size, x.dc_subjects.last.value]
p [:publisher, x.dc_publisher, x.dc_publishers.size]
x.dc_publisher = "first <publisher> &"
p [:set, x.dc_publisher, x.dc_publishers.first.value]
x.new_dc_publisher("second λ")
p [:append, x.dc_publisher, x.dc_publishers.size, x.dc_publishers.last.value]
p [:contributor, x.dc_contributor, x.dc_contributors.size]
x.dc_contributor = "first <contributor> &"
p [:set, x.dc_contributor, x.dc_contributors.first.value]
x.new_dc_contributor("second λ")
p [:append, x.dc_contributor, x.dc_contributors.size, x.dc_contributors.last.value]
p [:type, x.dc_type, x.dc_types.size]
x.dc_type = "first <type> &"
p [:set, x.dc_type, x.dc_types.first.value]
x.new_dc_type("second λ")
p [:append, x.dc_type, x.dc_types.size, x.dc_types.last.value]
p [:format, x.dc_format, x.dc_formats.size]
x.dc_format = "first <format> &"
p [:set, x.dc_format, x.dc_formats.first.value]
x.new_dc_format("second λ")
p [:append, x.dc_format, x.dc_formats.size, x.dc_formats.last.value]
p [:identifier, x.dc_identifier, x.dc_identifiers.size]
x.dc_identifier = "first <identifier> &"
p [:set, x.dc_identifier, x.dc_identifiers.first.value]
x.new_dc_identifier("second λ")
p [:append, x.dc_identifier, x.dc_identifiers.size, x.dc_identifiers.last.value]
p [:source, x.dc_source, x.dc_sources.size]
x.dc_source = "first <source> &"
p [:set, x.dc_source, x.dc_sources.first.value]
x.new_dc_source("second λ")
p [:append, x.dc_source, x.dc_sources.size, x.dc_sources.last.value]
p [:language, x.dc_language, x.dc_languages.size]
x.dc_language = "first <language> &"
p [:set, x.dc_language, x.dc_languages.first.value]
x.new_dc_language("second λ")
p [:append, x.dc_language, x.dc_languages.size, x.dc_languages.last.value]
p [:relation, x.dc_relation, x.dc_relations.size]
x.dc_relation = "first <relation> &"
p [:set, x.dc_relation, x.dc_relations.first.value]
x.new_dc_relation("second λ")
p [:append, x.dc_relation, x.dc_relations.size, x.dc_relations.last.value]
p [:coverage, x.dc_coverage, x.dc_coverages.size]
x.dc_coverage = "first <coverage> &"
p [:set, x.dc_coverage, x.dc_coverages.first.value]
x.new_dc_coverage("second λ")
p [:append, x.dc_coverage, x.dc_coverages.size, x.dc_coverages.last.value]
p [:rights, x.dc_rights, x.dc_rights_list.size]
x.dc_rights = "first <rights> &"
p [:set, x.dc_rights, x.dc_rights_list.first.value]
x.new_dc_rights("second λ")
p [:append, x.dc_rights, x.dc_rights_list.size, x.dc_rights_list.last.value]
p [:date, x.dc_date, x.dc_dates.size]
x.dc_date = Time.utc(2024, 2, 29)
p [:set, x.dc_date, x.dc_dates.first.value]
x.new_dc_date(Time.utc(2024, 3, 1))
p [:append, x.dc_date, x.dc_dates.size, x.dc_dates.last.value]
p [:alias, x.dc_rightses.equal?(x.dc_rights_list)]
