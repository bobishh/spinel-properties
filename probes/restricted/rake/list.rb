# targets: Rake::FileList#abbrev Rake::FileList#to_csv Rake::FileList#find_minimal_combination Rake::FileList#find_minimal_combination_and_count
require "rubygems"
require "abbrev"
require "shellwords"
require "csv"
require "minitest"
require "minitest/find_minimal_combination"
require "rake"
list = Rake::FileList["bar", "bat", "car", "c,at"]
p list.abbrev.sort
p list.to_csv
p list.find_minimal_combination { |items| items.include?("bar") }
p list.find_minimal_combination_and_count { |items| items.include?("bar") && items.include?("car") }
