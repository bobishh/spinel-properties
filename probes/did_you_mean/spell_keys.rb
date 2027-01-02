# targets: DidYouMean::Correctable#corrections DidYouMean::Correctable#detailed_message DidYouMean::Correctable#original_message DidYouMean::Correctable#spell_checker DidYouMean::KeyErrorChecker#corrections DidYouMean::NullChecker#corrections DidYouMean::PatternKeyNameChecker#corrections
require "did_you_mean"
h = {colour: 1}
begin
  h.fetch(:colur)
rescue KeyError => e
  p [:key, DidYouMean::KeyErrorChecker.new(e).corrections, e.spell_checker.class, e.corrections, e.original_message, e.detailed_message(highlight: false)]
end
begin
  h => {colur:}
rescue NoMatchingPatternKeyError => e
  p [:pattern, DidYouMean::PatternKeyNameChecker.new(e).corrections]
end
p [:null, DidYouMean::NullChecker.new.corrections]
