# targets: Thread#exit Thread#kill Thread#terminate Thread.exit Thread.kill
[:exit, :kill, :terminate, :class_exit, :class_kill].each do |action|
  log = []
  worker = Thread.new do
    begin
      log << :running
      case action
      when :exit then Thread.current.exit
      when :kill then Thread.current.kill
      when :terminate then Thread.current.terminate
      when :class_exit then Thread.exit
      when :class_kill then Thread.kill(Thread.current)
      end
      log << :returned
    ensure
      log << :cleanup
    end
  end
  worker.join
  p [action, worker.status, worker.value, log, worker.kill.equal?(worker)]
end
