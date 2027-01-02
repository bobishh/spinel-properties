# targets: IRB::ExtendCommandBundle#irb_load IRB::ExtendCommandBundle#irb_require
require "irb"
require "irb/ext/use-loader"
require "irb/command/load"
class LoadFixture
  include IRB::ExtendCommandBundle
  def irb_context
    nil
  end
end
receiver=LoadFixture.new
begin
  receiver.irb_load("")
rescue StandardError,LoadError => e
  p e.class
end
begin
  receiver.irb_require("")
rescue StandardError,LoadError => e
  p e.class
end
