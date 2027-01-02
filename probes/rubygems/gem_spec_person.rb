# targets: Gem::Specification#name= Gem::Specification#name Gem::Specification#version= Gem::Specification#version Gem::Specification#author= Gem::Specification#author Gem::Specification#authors= Gem::Specification#authors Gem::Specification#email= Gem::Specification#email Gem::Specification#homepage= Gem::Specification#homepage Gem::Specification#license= Gem::Specification#license Gem::Specification#licenses= Gem::Specification#licenses Gem::Specification#metadata= Gem::Specification#metadata Gem::Specification#summary= Gem::Specification#summary Gem::Specification#description= Gem::Specification#description Gem::Specification#date= Gem::Specification#date Gem::Specification#post_install_message= Gem::Specification#post_install_message
require "rubygems"
s = Gem::Specification.new("sample","1.0")
s.date = "2001-01-01"
s.name = "demo-name"
p [:name, s.name]
s.version = "2.3.pre"
p [:version, s.version]
s.author = "Single"
p [:author, s.author]
s.authors = ["A",["B"],nil,42]
p [:authors, s.authors]
s.email = ["abc@example.invalid"]
p [:email, s.email]
s.homepage = "https://example.invalid/"
p [:homepage, s.homepage]
s.license = "MIT"
p [:license, s.license]
s.licenses = ["MIT","BSD-2-Clause"]
p [:licenses, s.licenses]
s.metadata = {"key" => "value"}
p [:metadata, s.metadata]
s.summary = "  short\n  text  "
p [:summary, s.summary]
s.description = 42
p [:description, s.description]
s.date = "2024-02-29"
p [:date, s.date]
s.post_install_message = "Done"
p [:post_install_message, s.post_install_message]
