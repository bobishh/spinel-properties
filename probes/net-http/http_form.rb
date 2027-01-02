# targets: Net::HTTPHeader#form_data= Net::HTTPHeader#set_form Net::HTTPHeader#set_form_data
require "net/http"
r = Net::HTTP::Post.new("/")
r.set_form_data({"x"=>["1","2"],"q"=>"a b"})
p [:encoded, r.body, r.content_type]
r.form_data = {"empty"=>""}
p [:replace, r.body]
r.set_form([["a","b"]], "multipart/form-data")
p [:multipart, r.body, r.content_type]
begin
  r.set_form([], "text/plain")
rescue ArgumentError => e
  p [:bad, e.class]
end
