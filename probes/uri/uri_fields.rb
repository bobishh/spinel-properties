# targets: URI::Generic#decoded_password URI::Generic#decoded_user URI::Generic#password URI::Generic#password= URI::Generic#user URI::Generic#user= URI::Generic#userinfo URI::Generic#userinfo=
require "uri"
u=URI.parse("example://example.invalid/item")
p [:absent,u.userinfo,u.user,u.password]
u.user="a%20b"
u.password="c%3Ad"
p [:fields,u.userinfo,u.user,u.password,u.decoded_user,u.decoded_password]
u.userinfo="x:y"
p [:both,u.user,u.password,u.to_s]
u.userinfo=nil
p [:clear,u.userinfo,u.to_s]
