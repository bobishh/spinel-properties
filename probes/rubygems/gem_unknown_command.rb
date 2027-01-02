# targets: Gem::UnknownCommandError.attach_correctable Gem::UnknownCommandError#unknown_command Gem::UnknownCommandSpellChecker#error
require "rubygems"
k = Gem::UnknownCommandError
k.attach_correctable
e = k.new("unknown-fixture")
checker = Gem::UnknownCommandSpellChecker.new(e)
p [:name, e.unknown_command, checker.error.equal?(e)]
