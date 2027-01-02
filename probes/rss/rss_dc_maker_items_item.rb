# targets: RSS::Maker::ItemsBase::ItemBase#dc_contributor RSS::Maker::ItemsBase::ItemBase#dc_contributor= RSS::Maker::ItemsBase::ItemBase#dc_contributors RSS::Maker::ItemsBase::ItemBase#dc_coverage RSS::Maker::ItemsBase::ItemBase#dc_coverage= RSS::Maker::ItemsBase::ItemBase#dc_coverages RSS::Maker::ItemsBase::ItemBase#dc_creator RSS::Maker::ItemsBase::ItemBase#dc_creator= RSS::Maker::ItemsBase::ItemBase#dc_creators RSS::Maker::ItemsBase::ItemBase#dc_date RSS::Maker::ItemsBase::ItemBase#dc_date= RSS::Maker::ItemsBase::ItemBase#dc_dates RSS::Maker::ItemsBase::ItemBase#dc_description RSS::Maker::ItemsBase::ItemBase#dc_description= RSS::Maker::ItemsBase::ItemBase#dc_descriptions RSS::Maker::ItemsBase::ItemBase#dc_format RSS::Maker::ItemsBase::ItemBase#dc_format= RSS::Maker::ItemsBase::ItemBase#dc_formats RSS::Maker::ItemsBase::ItemBase#dc_identifier RSS::Maker::ItemsBase::ItemBase#dc_identifier= RSS::Maker::ItemsBase::ItemBase#dc_identifiers RSS::Maker::ItemsBase::ItemBase#dc_language RSS::Maker::ItemsBase::ItemBase#dc_language= RSS::Maker::ItemsBase::ItemBase#dc_languages RSS::Maker::ItemsBase::ItemBase#dc_publisher RSS::Maker::ItemsBase::ItemBase#dc_publisher= RSS::Maker::ItemsBase::ItemBase#dc_publishers RSS::Maker::ItemsBase::ItemBase#dc_relation RSS::Maker::ItemsBase::ItemBase#dc_relation= RSS::Maker::ItemsBase::ItemBase#dc_relations RSS::Maker::ItemsBase::ItemBase#dc_rights RSS::Maker::ItemsBase::ItemBase#dc_rights= RSS::Maker::ItemsBase::ItemBase#dc_rights_list RSS::Maker::ItemsBase::ItemBase#dc_rightses RSS::Maker::ItemsBase::ItemBase#dc_source RSS::Maker::ItemsBase::ItemBase#dc_source= RSS::Maker::ItemsBase::ItemBase#dc_sources RSS::Maker::ItemsBase::ItemBase#dc_subject RSS::Maker::ItemsBase::ItemBase#dc_subject= RSS::Maker::ItemsBase::ItemBase#dc_subjects RSS::Maker::ItemsBase::ItemBase#dc_title RSS::Maker::ItemsBase::ItemBase#dc_title= RSS::Maker::ItemsBase::ItemBase#dc_titles RSS::Maker::ItemsBase::ItemBase#dc_type RSS::Maker::ItemsBase::ItemBase#dc_type= RSS::Maker::ItemsBase::ItemBase#dc_types RSS::Maker::ItemsBase::ItemBase#new_dc_contributor RSS::Maker::ItemsBase::ItemBase#new_dc_coverage RSS::Maker::ItemsBase::ItemBase#new_dc_creator RSS::Maker::ItemsBase::ItemBase#new_dc_date RSS::Maker::ItemsBase::ItemBase#new_dc_description RSS::Maker::ItemsBase::ItemBase#new_dc_format RSS::Maker::ItemsBase::ItemBase#new_dc_identifier RSS::Maker::ItemsBase::ItemBase#new_dc_language RSS::Maker::ItemsBase::ItemBase#new_dc_publisher RSS::Maker::ItemsBase::ItemBase#new_dc_relation RSS::Maker::ItemsBase::ItemBase#new_dc_rights RSS::Maker::ItemsBase::ItemBase#new_dc_source RSS::Maker::ItemsBase::ItemBase#new_dc_subject RSS::Maker::ItemsBase::ItemBase#new_dc_title RSS::Maker::ItemsBase::ItemBase#new_dc_type
require "rss"
maker = RSS::Maker::RSS20.new
x = RSS::Maker::RSS20::Items::Item.new(maker)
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
