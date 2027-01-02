# targets: NilClass#& NilClass#=== NilClass#=~ NilClass#^ NilClass#nil? NilClass#rationalize NilClass#to_a NilClass#to_c NilClass#to_f NilClass#to_h NilClass#to_i NilClass#to_r NilClass#to_s NilClass#|
[nil, false, true, 0].each do |x|
  p [:logic, nil & x, nil | x, nil ^ x, nil === x, nil =~ x]
end
p [:nil, nil.nil?, nil.to_a, nil.to_h, nil.to_s]
p [:number, nil.to_i, nil.to_r, nil.to_f, nil.to_c, nil.rationalize]
