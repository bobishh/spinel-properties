# targets: Bundler.clean_exec Bundler.clean_system Bundler.original_exec Bundler.original_system Bundler.unbundled_exec Bundler.unbundled_system
require "bundler"

# Inspect each environment at dispatch without starting another process.
def Kernel.system(*args)
  [:system, args, ENV["BUNDLE_GEMFILE"]]
end
def Kernel.exec(*args)
  [:exec, args, ENV["BUNDLE_GEMFILE"]]
end
ENV["BUNDLE_GEMFILE"] = "fixture"
p [Bundler.original_system("fixture"), Bundler.original_exec("fixture"),
   Bundler.unbundled_system("fixture"), Bundler.unbundled_exec("fixture"), ENV["BUNDLE_GEMFILE"]]
[:clean_exec, :clean_system].each do |method|
  begin
    if method == :clean_exec
      Bundler.clean_exec("fixture")
    else
      Bundler.clean_system("fixture")
    end
  rescue Bundler::RemovedError => e
    p [method, e.class]
  end
end
