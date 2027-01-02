# targets: DidYouMean::TreeSpellChecker#augment DidYouMean::TreeSpellChecker#correct DidYouMean::TreeSpellChecker#dictionary DidYouMean::TreeSpellChecker#dictionary_without_leaves DidYouMean::TreeSpellChecker#dimensions DidYouMean::TreeSpellChecker#find_leaves DidYouMean::TreeSpellChecker#plausible_dimensions DidYouMean::TreeSpellChecker#possible_paths DidYouMean::TreeSpellChecker#separator DidYouMean::TreeSpellChecker#tree_depth
require "did_you_mean"
c = DidYouMean::TreeSpellChecker.new(dictionary: ["a/file", "a/file2", "b/other"], separator: "/")
p [:shape, c.separator, c.augment, c.dictionary, c.dictionary_without_leaves, c.dimensions, c.tree_depth]
p [:paths, c.find_leaves("a"), c.plausible_dimensions("a/fil"), c.possible_paths([["a","file"], ["b","other"]])]
p [:corrections, c.correct("a/fiel"), c.correct("unknown")]
