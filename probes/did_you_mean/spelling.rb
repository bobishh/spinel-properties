# targets: DidYouMean::Formatter#message_for DidYouMean::Formatter.message_for DidYouMean::Jaro.distance DidYouMean::JaroWinkler.distance DidYouMean::Levenshtein.distance DidYouMean::Levenshtein.min3 DidYouMean::SpellChecker#correct
require "did_you_mean"
checker = DidYouMean::SpellChecker.new(dictionary: ["color", "colour", "size"])
[["", ""], ["abc", "acb"], ["color", "colr"]].each do |a,b|
  p [:distance, DidYouMean::Levenshtein.distance(a,b), DidYouMean::Jaro.distance(a,b).round(4), DidYouMean::JaroWinkler.distance(a,b).round(4)]
end
p [:min, DidYouMean::Levenshtein.min3(2, 1, 1)]
["colr", "x"].each do |w|
  words = checker.correct(w)
  p [:suggest, words, DidYouMean::Formatter.message_for(words), DidYouMean::Formatter.new.message_for(words)]
end
