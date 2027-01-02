# targets: RDoc::Markdown#parse
require "rubygems"
require "rdoc"
require "rdoc/markdown"
samples = [
  "# Title\n\nSetext\n======\n\nSubtitle\n---\n\n> quoted\n> text\n\n---\n\n    code\n",
  "1. numbered\n2. second\n\n- bullet\n\n- more\n\n    continued\n",
  "Term\n: definition\n\n*em* _another_ **strong** __bold__ ~~cross~~\n",
  "[label](local 'title') ![alt](local) [x][a] [a]\n\n[a]: local \"x\"\n",
  "Here[^x] and ^[inline]\n\n[^x]: note\n",
  "&amp; &#233; &#x41; \\* <test@example.invalid> <https://example.invalid>  \nline\n",
  "|one|two|\n|:---|---:|\n|a|b|\n",
  "~~~ ruby\n42\n~~~\n\n```ruby\ntrue\n```\n",
  "`a` ``b`` ```c``` ````d```` `````e`````\n",
  "<!-- comment -->\n\n<style>p{}</style>\n\n<a href='local'>x</a>\n\n<hr />\n",
  "\uFEFFabc\n\n\tindent\n\n"
]
tags = %w[address blockquote center dd dir div dl dt fieldset form frameset h1 h2 h3 h4 h5 h6 head li menu noframes noscript ol p pre script table tbody td tfoot th thead tr ul]
tags.each { |tag| samples << "<#{tag}>element</#{tag}>\n\n" }
parser = RDoc::Markdown.new(RDoc::Markdown::DEFAULT_EXTENSIONS.dup)
parser.css = true
samples.each do |text|
  document = parser.parse(text)
  p document.parts.map { |part| part.class.name }
end
