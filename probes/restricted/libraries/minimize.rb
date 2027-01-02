# targets: Array#find_minimal_combination Array#find_minimal_combination_and_count ComboFinder#cache_result ComboFinder#d ComboFinder#find_minimal_combination
require "minitest/find_minimal_combination"
f=ComboFinder.new
f.d("sample")
items=[1,2,3,4]
p f.cache_result(true,items,{})
p f.find_minimal_combination(items) { |a| a.include?(2) }
p items.find_minimal_combination { |a| a.include?(3) }
p items.find_minimal_combination_and_count { |a| a.include?(1) && a.include?(4) }
