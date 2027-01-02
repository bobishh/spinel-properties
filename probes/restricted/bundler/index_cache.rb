# targets: Bundler::CompactIndexClient::CacheFile.write Bundler::CompactIndexClient::CacheFile#digests= Bundler::CompactIndexClient::CacheFile#write Bundler::CompactIndexClient::CacheFile#reset_digests Bundler::CompactIndexClient::CacheFile#open Bundler::CompactIndexClient::CacheFile#path Bundler::CompactIndexClient::CacheFile#digests? Bundler::CompactIndexClient::CacheFile#commit! Bundler::CompactIndexClient::CacheFile#verify Bundler::CompactIndexClient::CacheFile#commit Bundler::CompactIndexClient::CacheFile#original_path Bundler::CompactIndexClient::CacheFile#close Bundler::CompactIndexClient::CacheFile.copy Bundler::CompactIndexClient::CacheFile#initialize_digests Bundler::CompactIndexClient::CacheFile#size Bundler::CompactIndexClient::CacheFile#append Bundler::CompactIndexClient::Cache#directory Bundler::CompactIndexClient#names Bundler::CompactIndexClient.debug Bundler::CompactIndexClient::Parser#names Bundler::CompactIndexClient::Cache#names Bundler::CompactIndexClient#versions Bundler::CompactIndexClient::Parser#versions Bundler::CompactIndexClient::Cache#versions Bundler::CompactIndexClient#available? Bundler::CompactIndexClient::Parser#available? Bundler::CompactIndexClient#info Bundler::CompactIndexClient::Parser#info Bundler::CompactIndexClient::Cache#info Bundler::CompactIndexClient#dependencies Bundler::CompactIndexClient#latest_version Bundler::CompactIndexClient#reset! Bundler::CompactIndexClient::Cache#reset! Bundler::CompactIndexClient::Updater#update
require "rubygems"
require "bundler"
require "bundler/compact_index_client"
require "bundler/vendored_net_http"
require "digest/sha2"
dir = Pathname.new("index")
dir.mkdir
klass = Bundler::CompactIndexClient
files = klass::CacheFile
names = dir.join("names")
files.write(names,"---\nlib\n")
files.copy(names) do |temp|
  p [temp.size,temp.original_path == names,temp.path != names,temp.digests?]
  temp.digests = {"sha-256"=>Digest::SHA256.base64digest("---\nlib\nutil\n")}
  p temp.append("util\n")
end
files.new(dir.join("versions")) do |tmp|
  tmp.open { |f| f.write("lib 1,2,-1 digest\n") }
  tmp.commit!
end
index = klass.new(dir)
files.write(dir.join("info","lib"), "2 util:>= 1|ruby:>= 3\n")
p [index.names,index.versions.to_h,index.available?,index.info("lib"),index.dependencies(["lib"]),index.latest_version("lib").to_s]
index.reset!
# Synthetic headers and response body for a cache refresh.
response = Struct.new(:body) do
  def [](key)
    key == "ETag" ? '"fixture"' : nil
  end
end
fetch = lambda { |path,headers| response.new("offline #{path}") }
klass::Updater.new(fetch).update("names",dir.join("copy"),dir.join("tag")) # outcome=test_double
p [dir.join("copy").read,dir.join("tag").read]
