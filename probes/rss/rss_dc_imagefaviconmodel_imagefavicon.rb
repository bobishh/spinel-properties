# targets: RSS::ImageFaviconModel::ImageFavicon#dc_contributor RSS::ImageFaviconModel::ImageFavicon#dc_contributor= RSS::ImageFaviconModel::ImageFavicon#dc_contributors RSS::ImageFaviconModel::ImageFavicon#dc_coverage RSS::ImageFaviconModel::ImageFavicon#dc_coverage= RSS::ImageFaviconModel::ImageFavicon#dc_coverages RSS::ImageFaviconModel::ImageFavicon#dc_creator RSS::ImageFaviconModel::ImageFavicon#dc_creator= RSS::ImageFaviconModel::ImageFavicon#dc_creators RSS::ImageFaviconModel::ImageFavicon#dc_date RSS::ImageFaviconModel::ImageFavicon#dc_date= RSS::ImageFaviconModel::ImageFavicon#dc_dates RSS::ImageFaviconModel::ImageFavicon#dc_description RSS::ImageFaviconModel::ImageFavicon#dc_description= RSS::ImageFaviconModel::ImageFavicon#dc_descriptions RSS::ImageFaviconModel::ImageFavicon#dc_format RSS::ImageFaviconModel::ImageFavicon#dc_format= RSS::ImageFaviconModel::ImageFavicon#dc_formats RSS::ImageFaviconModel::ImageFavicon#dc_identifier RSS::ImageFaviconModel::ImageFavicon#dc_identifier= RSS::ImageFaviconModel::ImageFavicon#dc_identifiers RSS::ImageFaviconModel::ImageFavicon#dc_language RSS::ImageFaviconModel::ImageFavicon#dc_language= RSS::ImageFaviconModel::ImageFavicon#dc_languages RSS::ImageFaviconModel::ImageFavicon#dc_publisher RSS::ImageFaviconModel::ImageFavicon#dc_publisher= RSS::ImageFaviconModel::ImageFavicon#dc_publishers RSS::ImageFaviconModel::ImageFavicon#dc_relation RSS::ImageFaviconModel::ImageFavicon#dc_relation= RSS::ImageFaviconModel::ImageFavicon#dc_relations RSS::ImageFaviconModel::ImageFavicon#dc_rights RSS::ImageFaviconModel::ImageFavicon#dc_rights= RSS::ImageFaviconModel::ImageFavicon#dc_rights_list RSS::ImageFaviconModel::ImageFavicon#dc_rightses RSS::ImageFaviconModel::ImageFavicon#dc_source RSS::ImageFaviconModel::ImageFavicon#dc_source= RSS::ImageFaviconModel::ImageFavicon#dc_sources RSS::ImageFaviconModel::ImageFavicon#dc_subject RSS::ImageFaviconModel::ImageFavicon#dc_subject= RSS::ImageFaviconModel::ImageFavicon#dc_subjects RSS::ImageFaviconModel::ImageFavicon#dc_title RSS::ImageFaviconModel::ImageFavicon#dc_title= RSS::ImageFaviconModel::ImageFavicon#dc_titles RSS::ImageFaviconModel::ImageFavicon#dc_type RSS::ImageFaviconModel::ImageFavicon#dc_type= RSS::ImageFaviconModel::ImageFavicon#dc_types RSS::ImageFaviconModel::ImageFavicon#set_dc_contributor RSS::ImageFaviconModel::ImageFavicon#set_dc_coverage RSS::ImageFaviconModel::ImageFavicon#set_dc_creator RSS::ImageFaviconModel::ImageFavicon#set_dc_date RSS::ImageFaviconModel::ImageFavicon#set_dc_description RSS::ImageFaviconModel::ImageFavicon#set_dc_format RSS::ImageFaviconModel::ImageFavicon#set_dc_identifier RSS::ImageFaviconModel::ImageFavicon#set_dc_language RSS::ImageFaviconModel::ImageFavicon#set_dc_publisher RSS::ImageFaviconModel::ImageFavicon#set_dc_relation RSS::ImageFaviconModel::ImageFavicon#set_dc_rights RSS::ImageFaviconModel::ImageFavicon#set_dc_source RSS::ImageFaviconModel::ImageFavicon#set_dc_subject RSS::ImageFaviconModel::ImageFavicon#set_dc_title RSS::ImageFaviconModel::ImageFavicon#set_dc_type
require "rss"
x = RSS::ImageFaviconModel::ImageFavicon.new
p [:title, x.dc_title, x.dc_titles.size]
x.dc_title = "first <title> &"
p [:set, x.dc_title, x.dc_titles.first.value]
x.set_dc_title("second λ")
p [:replace, x.dc_title, x.dc_titles.size, x.dc_titles.last.value]
p [:description, x.dc_description, x.dc_descriptions.size]
x.dc_description = "first <description> &"
p [:set, x.dc_description, x.dc_descriptions.first.value]
x.set_dc_description("second λ")
p [:replace, x.dc_description, x.dc_descriptions.size, x.dc_descriptions.last.value]
p [:creator, x.dc_creator, x.dc_creators.size]
x.dc_creator = "first <creator> &"
p [:set, x.dc_creator, x.dc_creators.first.value]
x.set_dc_creator("second λ")
p [:replace, x.dc_creator, x.dc_creators.size, x.dc_creators.last.value]
p [:subject, x.dc_subject, x.dc_subjects.size]
x.dc_subject = "first <subject> &"
p [:set, x.dc_subject, x.dc_subjects.first.value]
x.set_dc_subject("second λ")
p [:replace, x.dc_subject, x.dc_subjects.size, x.dc_subjects.last.value]
p [:publisher, x.dc_publisher, x.dc_publishers.size]
x.dc_publisher = "first <publisher> &"
p [:set, x.dc_publisher, x.dc_publishers.first.value]
x.set_dc_publisher("second λ")
p [:replace, x.dc_publisher, x.dc_publishers.size, x.dc_publishers.last.value]
p [:contributor, x.dc_contributor, x.dc_contributors.size]
x.dc_contributor = "first <contributor> &"
p [:set, x.dc_contributor, x.dc_contributors.first.value]
x.set_dc_contributor("second λ")
p [:replace, x.dc_contributor, x.dc_contributors.size, x.dc_contributors.last.value]
p [:type, x.dc_type, x.dc_types.size]
x.dc_type = "first <type> &"
p [:set, x.dc_type, x.dc_types.first.value]
x.set_dc_type("second λ")
p [:replace, x.dc_type, x.dc_types.size, x.dc_types.last.value]
p [:format, x.dc_format, x.dc_formats.size]
x.dc_format = "first <format> &"
p [:set, x.dc_format, x.dc_formats.first.value]
x.set_dc_format("second λ")
p [:replace, x.dc_format, x.dc_formats.size, x.dc_formats.last.value]
p [:identifier, x.dc_identifier, x.dc_identifiers.size]
x.dc_identifier = "first <identifier> &"
p [:set, x.dc_identifier, x.dc_identifiers.first.value]
x.set_dc_identifier("second λ")
p [:replace, x.dc_identifier, x.dc_identifiers.size, x.dc_identifiers.last.value]
p [:source, x.dc_source, x.dc_sources.size]
x.dc_source = "first <source> &"
p [:set, x.dc_source, x.dc_sources.first.value]
x.set_dc_source("second λ")
p [:replace, x.dc_source, x.dc_sources.size, x.dc_sources.last.value]
p [:language, x.dc_language, x.dc_languages.size]
x.dc_language = "first <language> &"
p [:set, x.dc_language, x.dc_languages.first.value]
x.set_dc_language("second λ")
p [:replace, x.dc_language, x.dc_languages.size, x.dc_languages.last.value]
p [:relation, x.dc_relation, x.dc_relations.size]
x.dc_relation = "first <relation> &"
p [:set, x.dc_relation, x.dc_relations.first.value]
x.set_dc_relation("second λ")
p [:replace, x.dc_relation, x.dc_relations.size, x.dc_relations.last.value]
p [:coverage, x.dc_coverage, x.dc_coverages.size]
x.dc_coverage = "first <coverage> &"
p [:set, x.dc_coverage, x.dc_coverages.first.value]
x.set_dc_coverage("second λ")
p [:replace, x.dc_coverage, x.dc_coverages.size, x.dc_coverages.last.value]
p [:rights, x.dc_rights, x.dc_rights_list.size]
x.dc_rights = "first <rights> &"
p [:set, x.dc_rights, x.dc_rights_list.first.value]
x.set_dc_rights("second λ")
p [:replace, x.dc_rights, x.dc_rights_list.size, x.dc_rights_list.last.value]
p [:date, x.dc_date, x.dc_dates.size]
x.dc_date = Time.utc(2024, 2, 29)
p [:set, x.dc_date, x.dc_dates.first.value]
x.set_dc_date(Time.utc(2024, 3, 1))
p [:replace, x.dc_date, x.dc_dates.size, x.dc_dates.last.value]
p [:alias, x.dc_rightses.equal?(x.dc_rights_list)]
