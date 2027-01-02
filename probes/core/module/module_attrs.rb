# targets: Module#attr Module#attr_accessor Module#attr_reader Module#attr_writer
class AccessFixture
  attr :label
  attr_accessor :pair, :extra
  attr_reader :saved
  attr_writer :saved
end
x = AccessFixture.new
p [:initial, x.label, x.respond_to?(:label=), x.pair, x.saved]
x.pair = 0
x.saved = false
x.extra = [1]
p [:changed, x.pair, x.saved, x.extra, AccessFixture.new.extra]
x.freeze
begin
  x.pair = 1
rescue FrozenError => e
  p [:frozen, e.class, x.pair]
end
