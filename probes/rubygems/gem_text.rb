# targets: Gem::Text#clean_text Gem::Text#format_text Gem::Text#levenshtein_distance Gem::Text#min3 Gem::Text#truncate_text
require "rubygems/text"
x = Object.new.extend(Gem::Text)
p [:clean, x.clean_text("a\0b\n"), x.format_text("hello there all", 8, 1), x.truncate_text("abcdef", "sample", 4)]
p [:distance, x.min3(4,-1,0), x.levenshtein_distance("kitten","sitting"), x.levenshtein_distance("","abc")]
