# targets: FalseClass#& FalseClass#=== FalseClass#^ FalseClass#inspect FalseClass#to_s FalseClass#|
[false, true, nil, 0, ""].each do |v|
  p [v, false & v, false | v, false ^ v, false === v]
end
p [:render, false.inspect, false.to_s]
