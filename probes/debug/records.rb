# targets: DEBUGGER__::LineBreakpoint::NearestISeq#events DEBUGGER__::LineBreakpoint::NearestISeq#events= DEBUGGER__::LineBreakpoint::NearestISeq#iseq DEBUGGER__::LineBreakpoint::NearestISeq#iseq= DEBUGGER__::LineBreakpoint::NearestISeq#line DEBUGGER__::LineBreakpoint::NearestISeq#line= DEBUGGER__::LineBreakpoint::NearestISeq.[] DEBUGGER__::LineBreakpoint::NearestISeq.inspect DEBUGGER__::LineBreakpoint::NearestISeq.keyword_init? DEBUGGER__::LineBreakpoint::NearestISeq.members DEBUGGER__::LineBreakpoint::NearestISeq.new DEBUGGER__::PresetCommands#auto_continue DEBUGGER__::PresetCommands#auto_continue= DEBUGGER__::PresetCommands#commands DEBUGGER__::PresetCommands#commands= DEBUGGER__::PresetCommands#source DEBUGGER__::PresetCommands#source= DEBUGGER__::PresetCommands.[] DEBUGGER__::PresetCommands.inspect DEBUGGER__::PresetCommands.keyword_init? DEBUGGER__::PresetCommands.members DEBUGGER__::PresetCommands.new DEBUGGER__::SessionCommand#block DEBUGGER__::SessionCommand#block= DEBUGGER__::SessionCommand#cancel_auto_continue DEBUGGER__::SessionCommand#cancel_auto_continue= DEBUGGER__::SessionCommand#postmortem DEBUGGER__::SessionCommand#postmortem= DEBUGGER__::SessionCommand#repeat DEBUGGER__::SessionCommand#repeat= DEBUGGER__::SessionCommand#unsafe DEBUGGER__::SessionCommand#unsafe= DEBUGGER__::SessionCommand.[] DEBUGGER__::SessionCommand.inspect DEBUGGER__::SessionCommand.keyword_init? DEBUGGER__::SessionCommand.members DEBUGGER__::SessionCommand.new
require "debug/session"
raise "unexpected session" if defined?(DEBUGGER__::SESSION)

presets = DEBUGGER__::PresetCommands
p [presets.inspect, presets.keyword_init?, presets.members]
entry = presets.new([], "blue", false)
p [entry.commands, entry.source, entry.auto_continue]
entry.commands = [:sample]
entry.source = "red"
entry.auto_continue = true
p [entry.commands, entry.source, entry.auto_continue, entry == presets[[:sample], "red", true]]

flags = DEBUGGER__::SessionCommand
p [flags.inspect, flags.keyword_init?, flags.members]
item = flags.new
p [item.block, item.repeat, item.unsafe, item.cancel_auto_continue, item.postmortem]
item.block = :label
item.repeat = false
item.unsafe = false
item.cancel_auto_continue = true
item.postmortem = false
p [item.block, item.repeat, item.unsafe, item.cancel_auto_continue, item.postmortem]
p item == flags[:label, false, false, true, false]

positions = DEBUGGER__::LineBreakpoint::NearestISeq
p [positions.inspect, positions.keyword_init?, positions.members]
point = positions.new(nil, 7)
p [point.iseq, point.line, point.events]
point.iseq = :sample
point.line = 12
point.events = [:line]
p [point.iseq, point.line, point.events, point == positions[:sample, 12, [:line]]]
raise "unexpected session" if defined?(DEBUGGER__::SESSION)
