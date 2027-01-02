# targets: Date.valid_jd? Date.valid_ordinal? Date.valid_commercial?
require "date"
p [:julian, Date.valid_jd?(0), Date.valid_jd?(-1), Date.valid_jd?(nil)]
[2020, 2021].each do |year|
  [-1, 0, 1, 365, 366, 367].each { |n| p [:ordinal, year, n, Date.valid_ordinal?(year, n)] }
  [0, 1, 7, 8].each { |n| p [:week, year, n, Date.valid_commercial?(year, 53, n)] }
end
