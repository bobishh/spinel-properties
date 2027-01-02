# targets: Reline::DialogRenderInfo#bg_color Reline::DialogRenderInfo#bg_color= Reline::DialogRenderInfo#contents Reline::DialogRenderInfo#contents= Reline::DialogRenderInfo#face Reline::DialogRenderInfo#face= Reline::DialogRenderInfo#height Reline::DialogRenderInfo#height= Reline::DialogRenderInfo#pos Reline::DialogRenderInfo#pos= Reline::DialogRenderInfo#scrollbar Reline::DialogRenderInfo#scrollbar= Reline::DialogRenderInfo#width Reline::DialogRenderInfo#width= Reline::DialogRenderInfo.[] Reline::DialogRenderInfo.inspect Reline::DialogRenderInfo.keyword_init? Reline::DialogRenderInfo.members Reline::DialogRenderInfo.new
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::DialogRenderInfo
p [:type, k.inspect, k.members, k.keyword_init?]
x = k.new
y = k[pos: [0,1], contents: ["x"], face: :default, bg_color: :red, width: 4, height: 2, scrollbar: false]
p [:empty, x.to_a]
x.pos = [0,1]
x.contents = ["x"]
x.face = :default
x.bg_color = :red
x.width = 4
x.height = 2
x.scrollbar = false
p [:assigned, x.pos, x.contents, x.face, x.bg_color, x.width, x.height, x.scrollbar, x == y]
