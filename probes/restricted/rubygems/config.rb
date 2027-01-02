# targets: Gem::YAMLSerializer.dump Gem::YAMLSerializer.load Gem::YAMLSerializer.strip_comment Gem::SafeYAML.aliases_enabled= Gem::SafeYAML.aliases_enabled? Gem::SafeYAML.safe_load Gem::SafeYAML.load Gem::ConfigFile.dump_with_rubygems_yaml Gem::ConfigFile.load_with_rubygems_config_hash Gem::ConfigFile.deep_transform_config_keys! Gem::ConfigFile#args Gem::ConfigFile#config_file_name Gem::ConfigFile#backtrace Gem::ConfigFile#load_file Gem::ConfigFile#[] Gem::ConfigFile#== Gem::ConfigFile#[]= Gem::ConfigFile#handle_arguments Gem::ConfigFile#backtrace= Gem::ConfigFile#bulk_threshold= Gem::ConfigFile#concurrent_downloads= Gem::ConfigFile#cert_expiration_length_days= Gem::ConfigFile#install_extension_in_lib= Gem::ConfigFile#update_sources= Gem::ConfigFile#disable_default_gem_server= Gem::ConfigFile#ipv4_fallback_enabled= Gem::ConfigFile#sources= Gem::ConfigFile#home= Gem::ConfigFile#path= Gem::ConfigFile#verbose= Gem::ConfigFile#bulk_threshold Gem::ConfigFile#concurrent_downloads Gem::ConfigFile#cert_expiration_length_days Gem::ConfigFile#install_extension_in_lib Gem::ConfigFile#update_sources Gem::ConfigFile#disable_default_gem_server Gem::ConfigFile#ipv4_fallback_enabled Gem::ConfigFile#sources Gem::ConfigFile#home Gem::ConfigFile#path Gem::ConfigFile#verbose Gem::ConfigFile#really_verbose Gem::ConfigFile#ssl_ca_cert Gem::ConfigFile#ssl_client_cert Gem::ConfigFile#ssl_verify_mode Gem::ConfigFile#each Gem::ConfigFile#to_yaml Gem::ConfigFile#write Gem::ConfigFile#state_file_name Gem::ConfigFile#state_file_writable? Gem::ConfigFile#last_update_check= Gem::ConfigFile#last_update_check
require "rubygems"
require "rubygems/config_file"
require "rubygems/yaml_serializer"
Gem.load_yaml
settings = {"sample"=>{"items"=>["a","b"]},"title"=>"demo"}
yaml = Gem::YAMLSerializer.dump(settings)
p Gem::YAMLSerializer.load(yaml), Gem::YAMLSerializer.strip_comment("abc # def")
Gem::SafeYAML.aliases_enabled = false
p Gem::SafeYAML.aliases_enabled?,Gem::SafeYAML.safe_load(yaml),Gem::SafeYAML.load(yaml)
k = Gem::ConfigFile
p k.load_with_rubygems_config_hash(k.dump_with_rubygems_yaml({"custom"=>"setting"}))
p k.deep_transform_config_keys!({":verbose"=>"a","nested"=>{":level"=>"b"}})
File.write("gemrc","---\ncustom: initial\n")
config = k.new(["--config-file","gemrc","--backtrace","list"])
p config.args,config.config_file_name,config.backtrace,config.load_file("gemrc"),config["custom"],config == config.dup
config["custom"] = "updated"
config.handle_arguments(["--traceback","repeat"])
config.backtrace = false
config.bulk_threshold = 20
config.concurrent_downloads = 3
config.cert_expiration_length_days = 365
config.install_extension_in_lib = false
config.update_sources = false
config.disable_default_gem_server = true
config.ipv4_fallback_enabled = true
config.sources = ["https://example.invalid/"]
config.home = "gems"
config.path = "gems"
config.verbose = :really
p config.args,config.backtrace,config.bulk_threshold,config.concurrent_downloads,config.cert_expiration_length_days
p config.install_extension_in_lib,config.update_sources,config.disable_default_gem_server,config.ipv4_fallback_enabled
p config.sources,config.home,config.path,config.verbose,config.really_verbose,config.ssl_ca_cert,config.ssl_client_cert,config.ssl_verify_mode
config.each { |key,value| p value if key == "custom" }
p config.to_yaml.include?("updated")
config.write
p config.load_file("gemrc")["custom"]
p File.basename(config.state_file_name),config.state_file_writable?
config.last_update_check = 123
p config.last_update_check
