# targets: Kernel.autoload Kernel.autoload? Module#autoload Module#autoload?
module AutoScope; end
File.write("lazy_global.rb", "LazyGlobalFixture = 5\n")
File.write("lazy_scope.rb", "AutoScope::LazyToken = 6\n")
p [:absent, Kernel.autoload?(:LazyGlobalFixture), AutoScope.autoload?(:LazyToken)]
Kernel.autoload(:LazyGlobalFixture, "./lazy_global.rb")
AutoScope.autoload(:LazyToken, "./lazy_scope.rb")
p [:pending, Kernel.autoload?(:LazyGlobalFixture), AutoScope.autoload?(:LazyToken)]
p [:resolved, LazyGlobalFixture, AutoScope::LazyToken]
p [:cleared, Kernel.autoload?(:LazyGlobalFixture), AutoScope.autoload?(:LazyToken)]
