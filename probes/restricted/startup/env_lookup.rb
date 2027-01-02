# targets: ENV.clear ENV.[]= ENV.[] ENV.store ENV.fetch ENV.has_key? ENV.key? ENV.include? ENV.member? ENV.has_value? ENV.value? ENV.key ENV.assoc ENV.rassoc ENV.values_at ENV.length ENV.size ENV.empty?
ENV.clear
ENV["FIRST"] = "one"
ENV.store("SECOND", "two")
p [:read, ENV["FIRST"], ENV.fetch("SECOND"), ENV.fetch("UNKNOWN", "missing")]
p [:keys, ENV.has_key?("FIRST"), ENV.key?("FIRST"), ENV.include?("FIRST"), ENV.member?("FIRST"), ENV.key?("UNKNOWN")]
p [:values, ENV.has_value?("two"), ENV.value?("one"), ENV.key("two")]
p [:lookup, ENV.assoc("FIRST"), ENV.rassoc("two"), ENV.values_at("SECOND", "UNKNOWN", "FIRST")]
p [:size, ENV.length, ENV.size, ENV.empty?]
begin
  ENV.fetch("MISSING")
rescue KeyError => e
  p [:missing, e.class, e.key]
end
