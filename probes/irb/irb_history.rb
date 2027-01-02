# targets: IRB::History.history_file IRB::History.infinite? IRB::History.save_history IRB::History.save_history? IRB::HistorySavingAbility#load_history IRB::HistorySavingAbility#save_history IRB::HistorySavingAbility#support_history_saving? IRB::HistorySavingAbility#reset_history_counter
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "irb"
ENV["IRBRC"] = File.expand_path("local.irbrc")
ENV["XDG_CONFIG_HOME"] = Dir.pwd
ENV["IRB_LANG"] = "en_US.UTF-8"
IRB.setup(nil, argv: %w[-f --nocolorize --noautocomplete --nomultiline --nosingleline --noprompt])
IRB.conf[:USE_PAGER] = false
class LocalHistory
  include IRB::HistorySavingAbility
  HISTORY = []
end
IRB.conf[:HISTORY_FILE] = "my.history"
[true, false, -1, 2].each do |n|
  IRB.conf[:SAVE_HISTORY] = n
  p [IRB::History.save_history, IRB::History.save_history?, IRB::History.infinite?]
end
h = LocalHistory.new
p [File.basename(IRB::History.history_file), h.support_history_saving?]
File.write("my.history", "old\nline\n")
h.load_history
h.reset_history_counter
p LocalHistory::HISTORY
LocalHistory::HISTORY << "a\nb"
h.save_history
p File.read("my.history")
