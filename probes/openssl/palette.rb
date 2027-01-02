# targets: OpenSSL::Config.load OpenSSL::Config.parse OpenSSL::Config.parse_config OpenSSL::Config#sections OpenSSL::Config#inspect OpenSSL::Config#to_s OpenSSL::Config#get_value OpenSSL::Config#[] OpenSSL::Config#each
require "openssl"

empty = OpenSSL::Config.load
p [empty.inspect, empty.sections, empty.to_s]
source = "[palette]\nsky=blue\ngrass=green\n"
palette = OpenSSL::Config.parse(source)
p [palette.sections.sort, palette.get_value("palette", "sky"), palette.get_value("palette", "lake")]
rows = []
palette.each { |section, key, value| rows << [section, key, value] }
p rows.sort
p [palette["palette"].sort, OpenSSL::Config.parse_config(palette.to_s)["palette"] == palette["palette"]]
