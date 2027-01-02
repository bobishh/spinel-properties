# targets: Hash#any? Hash#empty? Hash#has_key? Hash#has_value? Hash#include? Hash#length Hash#member? Hash#size Hash#value?
[{}, {false => nil, nil => 1, :other => false}].each do |h|
  p [:counts, h.length, h.size, h.empty?, h.any?]
  [nil, false, :other, 1, 1.0, :absent].each do |key|
    p [:membership, key, h.has_key?(key), h.include?(key), h.member?(key), h.has_value?(key), h.value?(key)]
  end
  log = []
  hit = h.any? { |k, v| log << k; v == 1 }
  p [:predicate, hit, log]
end
