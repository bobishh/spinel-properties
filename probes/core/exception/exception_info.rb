# targets: Exception#backtrace_locations Exception#detailed_message Exception#full_message Exception#inspect Exception#respond_to? Exception.exception Exception.to_tty? Kernel.raise Kernel.fail
fresh = Exception.exception("empty")
p [:fresh, fresh.backtrace_locations, fresh.cause, fresh.inspect, fresh.respond_to?(:message), fresh.respond_to?(:other)]
p [:terminal, [true, false].include?(Exception.to_tty?)]
begin
  begin
    Kernel.fail ArgumentError, "inner"
  rescue ArgumentError
    Kernel.raise RuntimeError, "outer"
  end
rescue RuntimeError => e
  p [:cause, e.cause.class, e.cause.message, e.backtrace_locations.first.path == __FILE__]
  text = e.full_message(highlight: false)
  p [:message, e.detailed_message(highlight: false), text.include?("inner"), text.include?("outer")]
  begin
    e.full_message(order: :bad)
  rescue ArgumentError => err
    p [:invalid, err.class]
  end
end
