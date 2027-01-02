# targets: JSON.deprecation_warning
require "json"
p [:warning, JSON.deprecation_warning("synthetic warning", 0)]
