# targets: Net::HTTPHeader#[] Net::HTTPHeader#[]= Net::HTTPHeader#add_field Net::HTTPHeader#canonical_each Net::HTTPHeader#delete Net::HTTPHeader#each Net::HTTPHeader#each_capitalized Net::HTTPHeader#each_capitalized_name Net::HTTPHeader#each_header Net::HTTPHeader#each_key Net::HTTPHeader#each_name Net::HTTPHeader#each_value Net::HTTPHeader#fetch Net::HTTPHeader#get_fields Net::HTTPHeader#initialize_http_header Net::HTTPHeader#key? Net::HTTPHeader#length Net::HTTPHeader#size Net::HTTPHeader#to_hash
require "net/http"
h = Object.new.extend(Net::HTTPHeader)
h.initialize_http_header({"x-count"=>"1", "other"=>"abc"})
h.add_field("X-Count", "2")
h["foo"] = ["a","b"]
p [:lookup, h["X-COUNT"], h.get_fields("foo"), h.fetch("none", :absent), h.key?("OTHER"), h.size, h.length]
p [:names, h.each_name.to_a, h.each_key.to_a, h.each_value.to_a, h.each_capitalized_name.to_a]
p [:pairs, h.each.to_a, h.each_header.to_a, h.each_capitalized.to_a, h.canonical_each.to_a]
h.delete("Other")
h["foo"] = nil
p [:deleted, h.to_hash]
