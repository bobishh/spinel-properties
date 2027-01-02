# targets: ENV.replace ENV.keys ENV.values ENV.to_h ENV.to_hash ENV.to_a ENV.to_s ENV.inspect ENV.invert ENV.except ENV.slice ENV.each ENV.each_pair ENV.each_key ENV.each_value ENV.filter ENV.select ENV.reject
ENV.clear
ENV.replace("A" => "1", "B" => "2")
p [:map, ENV.keys.sort, ENV.values.sort, ENV.to_h.sort, ENV.to_hash.sort, ENV.to_a.sort]
p [:display, ENV.to_s, ENV.inspect.include?('"A"')]
p [:views, ENV.invert.sort, ENV.except("A"), ENV.slice("B", "missing")]
p [:walk, ENV.each.to_a.sort, ENV.each_pair.to_a.sort, ENV.each_key.to_a.sort, ENV.each_value.to_a.sort]
p [:select, ENV.filter { |_, v| v == "2" }, ENV.select { |k, _| k == "B" }, ENV.reject { |k, _| k == "A" }]
