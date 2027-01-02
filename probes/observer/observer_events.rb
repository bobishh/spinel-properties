# targets: Observable#add_observer Observable#changed Observable#changed? Observable#count_observers Observable#delete_observer Observable#delete_observers Observable#notify_observers
require "observer"
class Feed
  include Observable
end
class Listener
  def update(*args)
    p [:updated, args]
  end
end
f = Feed.new
x = Listener.new
f.add_observer(x)
f.add_observer(x)
p [:registered, f.count_observers, f.changed?]
f.notify_observers(:silent)
f.changed
p [:marked, f.changed?]
f.notify_observers(1, nil)
p [:reset, f.changed?]
f.delete_observer(x)
p [:after, f.count_observers]
f.add_observer(x)
f.delete_observers
p [:cleared, f.count_observers]
begin
  f.add_observer(Object.new)
rescue NoMethodError => e
  p [:missing, e.class]
end
