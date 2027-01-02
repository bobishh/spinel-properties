# targets: Bundler::Thor::Arguments.split Bundler::Thor::Argument#default Bundler::Thor::Argument#required? Bundler::Thor::Argument#required Bundler::Thor::Option#switch_name Bundler::Thor::Argument#name Bundler::Thor::Option#aliases Bundler::Thor::Options#parse Bundler::Thor::Options#peek Bundler::Thor::Options#check_unknown! Bundler::Thor::CoreExt::HashWithIndifferentAccess#[]= Bundler::Thor::CoreExt::HashWithIndifferentAccess#merge Bundler::Thor::CoreExt::HashWithIndifferentAccess#merge! Bundler::Thor::Option#group Bundler::Thor::Option#aliases_for_usage Bundler::Thor::Option#hide Bundler::Thor::Option#usage Bundler::Thor::Argument#banner Bundler::Thor::Option#boolean? Bundler::Thor::Argument#type Bundler::Thor::Argument#description Bundler::Thor::Option#show_default? Bundler::Thor::Argument#show_default? Bundler::Thor::Argument#enum Bundler::Thor::Option#human_name Bundler::Thor::CoreExt::HashWithIndifferentAccess#key? Bundler::Thor::Argument#human_name Bundler::Thor::Argument#enum_to_s Bundler::Thor::Argument#print_default Bundler::Thor::Argument#usage Bundler::Thor::Arguments.parse Bundler::Thor::Option.parse Bundler::Thor::Option#array? Bundler::Thor::Option#hash? Bundler::Thor::Option#lazy_default Bundler::Thor::Option#numeric? Bundler::Thor::Option#repeatable Bundler::Thor::Option#string? Bundler::Thor::Options#shift Bundler::Thor::Options#unshift Bundler::Thor::Options.to_switches Bundler::Thor::CoreExt::HashWithIndifferentAccess#except Bundler::Thor::CoreExt::HashWithIndifferentAccess#delete Bundler::Thor::CoreExt::HashWithIndifferentAccess#fetch Bundler::Thor::CoreExt::HashWithIndifferentAccess#reverse_merge Bundler::Thor::CoreExt::HashWithIndifferentAccess#slice Bundler::Thor::CoreExt::HashWithIndifferentAccess#values_at Bundler::Thor::CoreExt::HashWithIndifferentAccess#reverse_merge! Bundler::Thor::CoreExt::HashWithIndifferentAccess#replace Bundler::Thor::CoreExt::HashWithIndifferentAccess#to_hash Bundler::Thor::UndefinedCommandError::SpellChecker#error Bundler::Thor::UndefinedCommandError::SpellChecker#spell_checker Bundler::Thor::UndefinedCommandError#all_commands Bundler::Thor::UndefinedCommandError::SpellChecker#corrections Bundler::Thor::UnknownArgumentError::SpellChecker#error Bundler::Thor::UnknownArgumentError::SpellChecker#spell_checker Bundler::Thor::UnknownArgumentError#switches Bundler::Thor::UnknownArgumentError::SpellChecker#corrections Bundler::Thor::UnknownArgumentError#unknown
require "rubygems"
require "did_you_mean"
require "bundler"
require "bundler/vendored_thor"
t = Bundler::Thor
args = t::Argument.new("color",desc: "Output color",default: "red",required: false,enum: %w[red green])
p [args.banner,args.default,args.description,args.enum,args.enum_to_s,args.human_name,args.name,args.print_default,args.required,args.required?,args.show_default?,args.type,args.usage]
p t::Arguments.split(%w[green --verbose])
p t::Arguments.parse([args],%w[green])
o = t::Option.parse([:jobs,:j],2)
p [o.aliases,o.aliases_for_usage,o.array?,o.boolean?,o.group,o.hash?,o.hide,o.human_name,o.lazy_default,o.numeric?,o.repeatable,o.show_default?,o.string?,o.switch_name,o.usage]
opts = t::Options.new({"jobs"=>o})
p opts.parse(["--jobs=3"])
opts.check_unknown!
opts.unshift("tail")
p [opts.peek,opts.shift,t::Options.to_switches(jobs: 2,verbose: true)]
h = t::CoreExt::HashWithIndifferentAccess.new(name: "test")
h[:size] = 4
p [h["size"],h.except(:name),h.fetch(:name),h.key?(:size),h.merge(size: 6),h.reverse_merge(size: 9),h.slice(:size),h.values_at(:name,"size")]
h.merge!(level: 2)
h.reverse_merge!(color: "blue")
p [h.delete(:size),h.to_hash]
h.replace({"fresh"=>true})
p h
errors = [t::UndefinedCommandError.new("lits",%w[list info], "info"), t::UnknownArgumentError.new(%w[--jobs --verbose],["--job"])]
errors.each do |error|
  checker = error.class::SpellChecker.new(error)
  p [checker.error.class.name,checker.spell_checker.class.name,checker.corrections]
end
