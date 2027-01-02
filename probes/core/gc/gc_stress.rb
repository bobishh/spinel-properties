# targets: GC.stress=
previous = GC.stress
begin
  GC.stress = nil
  p [:nil, GC.stress]
  GC.stress = false
  p [:false, GC.stress]
ensure
  GC.stress = previous
end
p [:restored, GC.stress == previous]
