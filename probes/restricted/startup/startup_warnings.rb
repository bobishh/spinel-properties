# targets: Gem::BUNDLED_GEMS.build_message Gem::BUNDLED_GEMS.warning? Gem::BUNDLED_GEMS.uplevel LoadError#message
p [:warning, Gem::BUNDLED_GEMS.build_message("csv", :error).include?("3.4.0")]
p [:installed, Gem::BUNDLED_GEMS.warning?("csv", specs: {"csv" => true})]
message = Gem::BUNDLED_GEMS.warning?("csv.rb", specs: {})
p [:first, message.include?("csv"), Gem::BUNDLED_GEMS.warning?("csv", specs: {})]
def warning_depth
  Gem::BUNDLED_GEMS.uplevel
end
p [:depth, warning_depth.is_a?(Integer)]
p [:message, LoadError.new("missing fixture").message]
