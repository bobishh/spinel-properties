# targets: URI::File#check_password URI::File#check_user URI::File#check_userinfo URI::File#set_password URI::File#set_user URI::File#set_userinfo
require "uri"
f=URI.parse("file:///fixtures/name")
[:check_user,:check_password,:check_userinfo].each do |check|
  begin
    p f.public_send(check,"a")
  rescue URI::InvalidURIError => error
    p [check,error.class]
  end
end
p [f.set_password("a"),f.set_user("b"),f.set_userinfo("c"),f.to_s]
