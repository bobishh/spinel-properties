# targets: Ruby::Box.current Ruby::Box.enabled? RubyVM.stat RubyVM.keep_script_lines
p [:boxes, Ruby::Box.enabled?, Ruby::Box.current.nil?]
p [:vm, RubyVM.stat.is_a?(Hash), RubyVM.keep_script_lines]
begin
  RubyVM.stat(:missing_probe)
rescue ArgumentError => e
  p [:missing, e.class]
end
