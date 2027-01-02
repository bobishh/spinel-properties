# targets: ENV.update ENV.merge! ENV.delete ENV.delete_if ENV.keep_if ENV.filter! ENV.select! ENV.reject! ENV.shift ENV.rehash
ENV.clear
ENV.update("A" => "1", "B" => "2")
ENV.merge!("A" => "3", "C" => "4") { |key, old, fresh| old + fresh }
p [:merge, ENV.to_a.sort, ENV.delete("C"), ENV.delete("missing") { |name| name }]
ENV.delete_if { |key, _| key == "B" }
p [:delete, ENV.to_a]
ENV.update("B" => "2", "C" => "3")
ENV.keep_if { |key, _| key != "C" }
p [:keep, ENV.to_a.sort]
p [:filters, ENV.filter! { |_, value| value != "2" }.equal?(ENV), ENV.select! { true }, ENV.reject! { false }]
p [:shift, ENV.shift, ENV.shift, ENV.rehash]
