# targets: Psych::Store#dump Psych::Store#empty_marshal_checksum Psych::Store#empty_marshal_data Psych::Store#load Psych::Store#marshal_dump_supports_canonical_option?
require "rubygems"
require "yaml/store"
store = YAML::Store.new("local.yml")
payload = {"tags" => ["x", "y"], :count => 2}
p [:round_trip, store.load(store.dump(payload)) == payload]
empty = store.empty_marshal_data
p [:empty, store.load(empty), store.empty_marshal_checksum.bytesize.positive?]
p [:canonical, store.marshal_dump_supports_canonical_option?]
