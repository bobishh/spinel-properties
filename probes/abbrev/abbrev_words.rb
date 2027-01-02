# targets: Abbrev.abbrev
require "abbrev"
[[], ["cat", "car", "cat"], ["a", "ab", "abc", "λx"]].each do |words|
  p [:all, Abbrev.abbrev(words).sort]
  p [:filter, Abbrev.abbrev(words, "ca").sort, Abbrev.abbrev(words, /z/)]
end
