# targets: Array#abbrev
require "abbrev"
words = ["car", "cart", "care", "cat", "dog"]
p [:ambiguous, words.abbrev.sort]
p [:prefix, words.abbrev("car").sort]
p [:none, [].abbrev.to_a]
