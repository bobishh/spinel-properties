# targets: URI::FTP#merge URI::FTP#path URI::FTP#to_s URI::FTP#typecode URI::FTP#typecode= URI::FTP.build URI::FTP.new2
require "uri"
ftp = URI::FTP.build(host: "files.invalid", path: "data", typecode: "i")
p [:initial, ftp.path, ftp.typecode, ftp.to_s]
ftp.typecode = "a"
begin
  p [:change, ftp.merge("other").to_s, ftp.to_s]
rescue NoMethodError => e
  p [:change, e.class, ftp.to_s]
end
begin
  p [:new, URI::FTP.new2(nil, nil, "example.invalid", nil, "doc", "i").to_s]
rescue NoMethodError => e
  p [:constructor, e.class, e.name]
end
