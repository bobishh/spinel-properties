# targets: CSV::InvalidEncodingError#encoding CSV::MalformedCSVError#line_number CSV::MalformedCSVError#lineno
require "csv"
e=CSV::InvalidEncodingError.new("UTF-8",4)
p e.encoding
[1,4].each do |i|
  err=CSV::MalformedCSVError.new("bad quote",i)
  p [err.line_number,err.lineno]
end
