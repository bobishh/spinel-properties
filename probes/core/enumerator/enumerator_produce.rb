# targets: Enumerator.produce
calls = []
values = Enumerator.produce(2) { |n| calls << n; n * 2 }
p [:prefix, values.take(4), calls]
p [:empty, values.take(0), calls]
p [:nil_seed, Enumerator.produce(nil) { |n| n.nil? ? 1 : n + 1 }.take(3)]
counter = 0
p [:unseeded, Enumerator.produce { counter += 1 }.take(3), counter]
