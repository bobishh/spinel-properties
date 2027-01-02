# targets: Proc#source_location Proc#inspect Proc#to_s
f = ->(x) { x }
g = proc { 0 }
[f, g, :to_s.to_proc].each do |fn|
  loc = fn.source_location
  p [:source, loc && loc.first == __FILE__, loc && loc[1]]
  p [:description, fn.inspect.start_with?("#<Proc:"), fn.inspect.include?("lambda"), fn.to_s == fn.inspect]
end
