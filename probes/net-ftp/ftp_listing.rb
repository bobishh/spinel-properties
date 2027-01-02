# targets: Net::FTP::MLSxEntry#appendable? Net::FTP::MLSxEntry#charset Net::FTP::MLSxEntry#creatable? Net::FTP::MLSxEntry#create Net::FTP::MLSxEntry#deletable? Net::FTP::MLSxEntry#directory? Net::FTP::MLSxEntry#directory_makable? Net::FTP::MLSxEntry#enterable? Net::FTP::MLSxEntry#facts Net::FTP::MLSxEntry#file? Net::FTP::MLSxEntry#lang Net::FTP::MLSxEntry#listable? Net::FTP::MLSxEntry#media_type Net::FTP::MLSxEntry#modify Net::FTP::MLSxEntry#pathname Net::FTP::MLSxEntry#perm Net::FTP::MLSxEntry#purgeable? Net::FTP::MLSxEntry#readable? Net::FTP::MLSxEntry#renamable? Net::FTP::MLSxEntry#size Net::FTP::MLSxEntry#type Net::FTP::MLSxEntry#unique Net::FTP::MLSxEntry#writable?
require "net/ftp"
[{"type"=>"file", "perm"=>"arw", "size"=>0, "modify"=>"m", "create"=>"c", "charset"=>"UTF-8", "media-type"=>"text/plain", "unique"=>"local", "lang"=>"en"}, {"type"=>"cdir","perm"=>"cdeflmp"}, {"perm"=>""}].each do |facts|
  e = Net::FTP::MLSxEntry.new(facts, "name with spaces")
  p [:facts, e.facts == facts, e.pathname, e.type, e.size, e.create, e.modify, e.perm, e.lang, e.charset, e.media_type, e.unique]
  p [:kind, e.file?, e.directory?, e.readable?, e.writable?, e.appendable?, e.creatable?, e.deletable?]
  p [:folder, e.enterable?, e.renamable?, e.listable?, e.directory_makable?, e.purgeable?]
end
