# targets: TrueClass#& TrueClass#=== TrueClass#^ TrueClass#inspect TrueClass#to_s TrueClass#|
[false, true, nil, 0, ""].each do |v|
  p [v, true & v, true | v, true ^ v, true === v]
end
p [:render, true.inspect, true.to_s]
