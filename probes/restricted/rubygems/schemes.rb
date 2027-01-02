# targets: Gem::URI::File.build Gem::URI::File#set_host Gem::URI::File#set_port Gem::URI::File#set_user Gem::URI::File#set_userinfo Gem::URI::File#set_password Gem::URI::File#check_user Gem::URI::File#check_password Gem::URI::File#check_userinfo Gem::URI::FTP.build Gem::URI::FTP#typecode= Gem::URI::FTP#path Gem::URI::FTP#typecode Gem::URI::FTP#to_s Gem::URI::FTP#merge Gem::URI::FTP.new2 Gem::URI::MailTo.build Gem::URI::MailTo#to= Gem::URI::MailTo#headers= Gem::URI::MailTo#headers Gem::URI::MailTo#to Gem::URI::MailTo#to_mailtext Gem::URI::MailTo#to_rfc822text Gem::URI::MailTo#to_s Gem::URI::LDAP.build Gem::URI::LDAP#dn= Gem::URI::LDAP#attributes= Gem::URI::LDAP#scope= Gem::URI::LDAP#filter= Gem::URI::LDAP#extensions= Gem::URI::LDAP#hierarchical? Gem::URI::LDAP#dn Gem::URI::LDAP#attributes Gem::URI::LDAP#scope Gem::URI::LDAP#filter Gem::URI::LDAP#extensions
require "rubygems"
require "rubygems/vendor/uri/lib/uri"
f = Gem::URI::File.build(path:"/docs")
f.set_host("localhost")
f.set_port(9000)
f.set_user(nil)
f.set_userinfo(nil)
f.set_password(nil)
p f.to_s
begin
  f.check_user("sample") # outcome Gem::URI::InvalidURIError
rescue Gem::URI::InvalidURIError => ex
  p ex.message
end
begin
  f.check_password(nil) # outcome Gem::URI::InvalidURIError
rescue Gem::URI::InvalidURIError => ex
  p ex.message
end
begin
  f.check_userinfo("sample") # outcome Gem::URI::InvalidURIError
rescue Gem::URI::InvalidURIError => ex
  p ex.message
end
ftp = Gem::URI::FTP.build(host:"example.invalid",path:"/path/file")
ftp.typecode = "i"
p ftp.path,ftp.typecode,ftp.to_s,ftp.merge(ftp.dup).to_s
begin
  Gem::URI::FTP.new2(nil,nil,"example.invalid",21,"/test","a") # outcome NoMethodError
rescue NoMethodError => ex
  raise unless ex.name == :split
  p ex.name
end
mail = Gem::URI::MailTo.build(to:"one@example.invalid",headers:{"Subject"=>"Fixture"})
mail.to = "two@example.invalid"
mail.headers = "Subject=Update"
p mail.headers,mail.to,mail.to_mailtext,mail.to_rfc822text,mail.to_s
ldap = Gem::URI::LDAP.build(host:"example.invalid",dn:"/dc=invalid")
ldap.dn = "/ou=team,dc=invalid"
ldap.attributes = "cn,sn"
ldap.scope = "sub"
ldap.filter = "(cn=A)"
ldap.extensions = "x-test"
p ldap.hierarchical?,ldap.dn,ldap.attributes,ldap.scope,ldap.filter,ldap.extensions,ldap.to_s
