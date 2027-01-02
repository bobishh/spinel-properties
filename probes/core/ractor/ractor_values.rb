# targets: Ractor.[] Ractor.[]= Ractor#[] Ractor#[]= Ractor.store_if_absent
r = Ractor.current
r[:fixture_one] = false
Ractor[:fixture_two] = 5
p [:first, Ractor[:fixture_one], r[:fixture_two], Ractor.store_if_absent(:fixture_one) { 1 }]
p [:fallback, Ractor.store_if_absent(:fixture_three) { 7 }, r[:fixture_three]]
r[:fixture_one] = nil
p [:deleted, Ractor[:fixture_one]]
