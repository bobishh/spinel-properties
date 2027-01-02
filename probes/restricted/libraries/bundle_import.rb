# targets: Kernel.no_warning_require
ENV["BUNDLE_GEMFILE"]=File.expand_path("Gemfile")
File.write("Gemfile","")
require "bundler/setup"
p Kernel.no_warning_require("stringio")
p Kernel.no_warning_require("stringio")
