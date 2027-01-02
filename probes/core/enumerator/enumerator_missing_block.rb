# targets: Enumerator.produce
begin
  p [:missing, Enumerator.produce(1)]
rescue ArgumentError => e
  p [:missing, e.class]
end
