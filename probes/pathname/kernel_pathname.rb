# targets: Kernel.Pathname
require "pathname"
p [:path, Kernel.Pathname("a/b/../c").cleanpath.to_s, Kernel.Pathname("").to_s]
begin
  Kernel.Pathname(nil)
rescue TypeError => e
  p [:bad, e.class]
end
