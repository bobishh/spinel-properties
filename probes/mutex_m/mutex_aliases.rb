# targets: Mutex_m.append_features Mutex_m.define_aliases Mutex_m.prepend_features
require "mutex_m"
class AddedLock; end
class PrependedLock; end
Mutex_m.append_features(AddedLock)
Mutex_m.prepend_features(PrependedLock)
Mutex_m.define_aliases(AddedLock)
[AddedLock.new, PrependedLock.new].each do |m|
  p [m.class, m.try_lock, m.locked?, m.mu_locked?]
  m.unlock
  p [:block, m.synchronize { m.locked? }, m.locked?]
end
