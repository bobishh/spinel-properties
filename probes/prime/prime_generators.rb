# targets: Prime::EratosthenesGenerator#next Prime::EratosthenesGenerator#rewind Prime::EratosthenesGenerator#succ Prime::EratosthenesSieve#get_nth_prime Prime::Generator23#next Prime::Generator23#rewind Prime::Generator23#succ Prime::TrialDivision#[] Prime::TrialDivisionGenerator#next Prime::TrialDivisionGenerator#rewind Prime::TrialDivisionGenerator#succ
require "prime"
[Prime::EratosthenesGenerator.new, Prime::Generator23.new, Prime::TrialDivisionGenerator.new].each do |generator|
  p [:first, generator.next, generator.succ, generator.next]
  generator.rewind
  p [:again, generator.succ, generator.next]
end
[0, 1, 5, 9].each do |i|
  p [:index, i, Prime::TrialDivision.instance[i], Prime::EratosthenesSieve.instance.get_nth_prime(i)]
end
