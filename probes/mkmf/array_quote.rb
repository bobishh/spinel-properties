# targets: Array#quote
require "mkmf"
words = ["captain", "two words", "", "a\tb"]
p [:spaces, words.quote, words]
p [:empty, [].quote]
