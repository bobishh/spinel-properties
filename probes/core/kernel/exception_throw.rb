# targets: Kernel.catch Kernel.throw UncaughtThrowError#to_s
log = []
result = Kernel.catch(:outer) do
  Kernel.catch(:inner) do
    begin
      Kernel.throw(:outer, false)
    ensure
      log << :cleanup
    end
  end
  :missed
end
p [:caught, result, log]
begin
  Kernel.throw(:absent, 4)
rescue UncaughtThrowError => e
  p [:missing, e.to_s, e.tag, e.value]
end
