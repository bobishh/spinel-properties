# targets: ErrorHighlight.formatter ErrorHighlight.formatter= ErrorHighlight.spot ErrorHighlight::CoreExt#detailed_message ErrorHighlight::DefaultFormatter.max_snippet_width ErrorHighlight::DefaultFormatter.max_snippet_width= ErrorHighlight::DefaultFormatter.message_for
require "error_highlight"
k=ErrorHighlight::DefaultFormatter
saved=k.max_snippet_width
begin
 ErrorHighlight.formatter=k
 k.max_snippet_width=80
 p [k.max_snippet_width,ErrorHighlight.formatter==k]
 nil.missing_operation
rescue NoMethodError => e
 spot=ErrorHighlight.spot(e)
 p [spot[:first_column],spot[:last_column],k.message_for(spot),e.detailed_message(highlight:false).include?("missing_operation")]
ensure
 k.max_snippet_width=saved
end
