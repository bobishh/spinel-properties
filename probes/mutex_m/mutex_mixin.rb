# targets: Mutex_m#mu_extended Mutex_m#mu_lock Mutex_m#mu_locked? Mutex_m#mu_synchronize Mutex_m#mu_try_lock Mutex_m#mu_unlock Mutex_m#sleep Mutex_m.extend_object
require "mutex_m"
m = Object.new
Mutex_m.extend_object(m)
m.mu_extended
p [:idle, m.mu_locked?, m.locked?]
m.mu_lock
p [:entered, m.mu_locked?, m.mu_try_lock]
m.sleep(0)
m.mu_unlock
begin
  m.mu_synchronize { raise "stop" }
rescue RuntimeError => e
  p [:cleanup, e.message, m.mu_locked?]
end
