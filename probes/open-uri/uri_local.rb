# targets: URI.open
require "open-uri"
File.write("owned.txt","local")
p URI.open("owned.txt", "r", &:read)
