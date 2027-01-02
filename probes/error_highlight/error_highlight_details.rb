# targets: ErrorHighlight::CoreExt#detailed_message
require "error_highlight"
begin
  12 + "one"
rescue TypeError => error
  plain = error.detailed_message(highlight: false,error_highlight: false)
  marked = error.detailed_message(highlight: false)
  styled = error.detailed_message(highlight: true)
  p [:message,plain,marked.start_with?(plain),marked.include?('12 + "one"')]
  p [:style,marked.include?("^"),styled.include?("\e[")]
end
