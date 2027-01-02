# targets: DEBUGGER__::SkipPathHelper#skip_location? DEBUGGER__::ThreadClient::Recorder#append DEBUGGER__::ThreadClient::Recorder#backup_frames DEBUGGER__::ThreadClient::Recorder#backup_frames= DEBUGGER__::ThreadClient::Recorder#can_step_back? DEBUGGER__::ThreadClient::Recorder#current_frame DEBUGGER__::ThreadClient::Recorder#current_position DEBUGGER__::ThreadClient::Recorder#disable DEBUGGER__::ThreadClient::Recorder#enable DEBUGGER__::ThreadClient::Recorder#enabled? DEBUGGER__::ThreadClient::Recorder#index DEBUGGER__::ThreadClient::Recorder#log DEBUGGER__::ThreadClient::Recorder#log_index DEBUGGER__::ThreadClient::Recorder#replaying? DEBUGGER__::ThreadClient::Recorder#step_back DEBUGGER__::ThreadClient::Recorder#step_forward DEBUGGER__::ThreadClient::Recorder#step_reset
require "debug/session"
raise "debugger already started" if defined?(DEBUGGER__::SESSION)
d = DEBUGGER__
d.skip_all
rec = d::ThreadClient::Recorder.new
rec.enable
p [rec.enabled?, rec.skip_location?(caller_locations(0, 1).first)]
rec.disable
Frame = Struct.new(:location)
rec.backup_frames = [Frame.new("current")]
rec.append([Frame.new("first")])
rec.append([Frame.new("last")])
p [rec.backup_frames.first.location, rec.enabled?, rec.log.size, rec.index, rec.can_step_back?]
rec.step_back(3)
p [rec.index, rec.log_index, rec.can_step_back?, rec.current_frame.first.location, rec.replaying?]
rec.step_forward(1)
rec.current_position
rec.step_forward(3)
p [rec.current_frame.first.location, rec.backup_frames]
rec.step_reset
p [rec.index, rec.replaying?]
