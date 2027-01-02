# targets: Enumerator::Lazy#collect Enumerator::Lazy#collect_concat Enumerator::Lazy#compact Enumerator::Lazy#each_with_index Enumerator::Lazy#eager Enumerator::Lazy#enum_for Enumerator::Lazy#filter Enumerator::Lazy#find_all Enumerator::Lazy#grep Enumerator::Lazy#lazy Enumerator::Lazy#reject Enumerator::Lazy#to_enum
input = [nil, 1, 2, 2, 3].lazy
seen = []
values = input.compact.collect { |n| seen << n; n * 2 }
p [:lazy, seen.dup, values.lazy.equal?(values)]
p [:first, values.take(2).force, seen]
p [:flatten, input.compact.collect_concat { |x| [x, -x] }.first(3)]
p [:select, input.filter { |x| x == 2 }.force, input.find_all { |x| x.nil? }.force, input.reject { |x| x }.force]
p [:pattern, input.grep(2..4).force, input.grep(String).force]
p [:forms, input.eager.class, input.each_with_index.to_a, input.enum_for(:each).first, input.to_enum(:each).take(2).force]
