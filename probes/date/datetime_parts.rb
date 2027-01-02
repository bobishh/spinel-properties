# targets: DateTime._strptime
require "date"
["2024 060 08:09:10 -0230", "not-a-date"].each do |s|
  p [:strptime, s, DateTime._strptime(s, "%Y %j %T %z")]
end
