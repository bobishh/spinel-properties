# targets: Array#shelljoin
require "shellwords"
args = ["plain", "two words", "", "a'b", "a\nb"]
p [:join, args.shelljoin]
p [:empty, [].shelljoin]
