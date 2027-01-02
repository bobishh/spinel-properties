# targets: Ripper::TokenPattern#match Ripper::TokenPattern#match_list Ripper::TokenPattern.compile Ripper::TokenPattern::MatchData#string Ripper.slice Ripper.token_match
require "ripper"
pattern=Ripper::TokenPattern.compile("ident")
["abc","1"].each do |src|
  item=pattern.match(src)
  p [item && item.string, Ripper.slice(src,"ident"),!!Ripper.token_match(src,"ident"),!!pattern.match_list(Ripper.lex(src))]
end
