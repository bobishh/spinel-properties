# targets: Gem::BUNDLED_GEMS.replace_require
Gem::BUNDLED_GEMS.replace_require([])
p [:installed, Kernel.respond_to?(:no_warning_require)]
p [:repeat, Gem::BUNDLED_GEMS.replace_require([])]
