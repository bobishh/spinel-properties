a = [1].freeze
begin
  p a.replace(a)
rescue FrozenError
  p :frozen
end
