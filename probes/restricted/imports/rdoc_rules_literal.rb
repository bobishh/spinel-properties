# targets: RDoc::Markdown::Literals#_Spacechar RDoc::Markdown::Literals#_Newline RDoc::Markdown::Literals#_BOM RDoc::Markdown::Literals#_Alphanumeric RDoc::Markdown::Literals#_AlphanumericAscii
require "rubygems"
require "rdoc"
require "rdoc/markdown"
parser = RDoc::Markdown::Literals.new("")
parser.setup_parser(" ")
p [:Spacechar, !!parser._Spacechar, parser.pos]
parser.setup_parser("\n")
p [:Newline, !!parser._Newline, parser.pos]
parser.setup_parser("﻿")
p [:BOM, !!parser._BOM, parser.pos]
parser.setup_parser("word\n\n")
p [:Alphanumeric, !!parser._Alphanumeric, parser.pos]
parser.setup_parser("word\n\n")
p [:AlphanumericAscii, !!parser._AlphanumericAscii, parser.pos]
