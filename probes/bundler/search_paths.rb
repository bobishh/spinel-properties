# targets: Gem::Specification.load_defaults Gem.find_default_spec Gem.find_unresolved_default_spec Gem.clear_default_specs Gem.find_files_from_load_path Gem.load_path_insert_index Gem.add_to_load_path Bundler.which Bundler.find_executable Bundler.git_present? Gem::Specification#add_self_to_load_path
ENV.replace("HOME" => Dir.pwd, "GEM_HOME" => "owned", "GEM_PATH" => "owned", "PATH" => File.expand_path("empty"))
require "bundler"
Dir.mkdir("empty")
p [:absent, Bundler.which("fixture"), Bundler.find_executable("empty/sample"), Bundler.git_present?]
Gem.instance_variable_set(:@default_specifications_dir, "empty")
Gem.instance_variable_set(:@loaded_specs, {})
spec = Gem::Specification.new("item", "1")
Gem.instance_variable_set(:@path_to_default_spec_map, {"item" => spec})
p [:default, Gem.find_default_spec("item").full_name, Gem.find_unresolved_default_spec("item").equal?(spec)]
Gem.clear_default_specs
Gem::Specification.load_defaults
p [:cleared, Gem.find_default_spec("item")]
Dir.mkdir("items")
File.write("items/local.rb", "# sample\n")
marker = +"site"
marker.instance_variable_set(:@gem_prelude_index, true)
$LOAD_PATH.replace(["first", marker])
p [:insert, Gem.load_path_insert_index]
Gem.add_to_load_path("items")
p [:paths, $LOAD_PATH, Gem.find_files_from_load_path("local").map { |f| File.basename(f) }]
spec.full_gem_path = File.expand_path("fixture")
spec.add_self_to_load_path
p [:added, $LOAD_PATH.map { |v| v.delete_prefix(Dir.pwd + "/") }]
