# targets: Gem.post_build Gem.post_build_hooks Gem.done_installing Gem.done_installing_hooks Gem.post_install Gem.post_install_hooks Gem.post_reset Gem.post_reset_hooks Gem.post_uninstall Gem.post_uninstall_hooks Gem.pre_install Gem.pre_install_hooks Gem.pre_reset Gem.pre_reset_hooks Gem.pre_uninstall Gem.pre_uninstall_hooks
require "rubygems"
hook = proc { :post_build }
list = Gem.post_build_hooks
size = list.size
begin
  Gem.post_build(&hook)
  p [:post_build, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
hook = proc { :done_installing }
list = Gem.done_installing_hooks
size = list.size
begin
  Gem.done_installing(&hook)
  p [:done_installing, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
hook = proc { :post_install }
list = Gem.post_install_hooks
size = list.size
begin
  Gem.post_install(&hook)
  p [:post_install, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
hook = proc { :post_reset }
list = Gem.post_reset_hooks
size = list.size
begin
  Gem.post_reset(&hook)
  p [:post_reset, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
hook = proc { :post_uninstall }
list = Gem.post_uninstall_hooks
size = list.size
begin
  Gem.post_uninstall(&hook)
  p [:post_uninstall, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
hook = proc { :pre_install }
list = Gem.pre_install_hooks
size = list.size
begin
  Gem.pre_install(&hook)
  p [:pre_install, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
hook = proc { :pre_reset }
list = Gem.pre_reset_hooks
size = list.size
begin
  Gem.pre_reset(&hook)
  p [:pre_reset, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
hook = proc { :pre_uninstall }
list = Gem.pre_uninstall_hooks
size = list.size
begin
  Gem.pre_uninstall(&hook)
  p [:pre_uninstall, list.size - size, list.last.equal?(hook)]
ensure
  list.delete(hook)
end
