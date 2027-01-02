# targets: CSV#flock
require "csv"
CSV.open("x", "w") do |out|
  p [:lock, out.flock(File::LOCK_EX | File::LOCK_NB)]
  p [:unlock, out.flock(File::LOCK_UN)]
end
