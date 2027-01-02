# targets: DidYouMean.correct_error DidYouMean.formatter DidYouMean.formatter= DidYouMean.spell_checkers
require "did_you_mean"
class TestError < StandardError
end
DidYouMean.correct_error(TestError, DidYouMean::NullChecker)
p [:registered, DidYouMean.spell_checkers["TestError"]]
DidYouMean.formatter = DidYouMean::Formatter
p [:format, DidYouMean.formatter.message_for(["item"])]
