# targets: Kernel.exit Kernel.abort Process.exit Process.abort
[true,false,3].each do |status|
  begin
    Kernel.exit(status)
  rescue SystemExit => e
    p [:kernel,e.status,e.success?]
  end
  begin
    Process.exit(status)
  rescue SystemExit => e
    p [:process,e.status,e.success?]
  end
end
begin
  Kernel.abort
rescue SystemExit => e
  p [:kernel_abort,e.status,e.success?]
end
begin
  Process.abort
rescue SystemExit => e
  p [:process_abort,e.status,e.success?]
end
