require "json"
def run_request(f)
  s = decode_string(f[1])
  n = f[2].to_i
  case f[0]
  when "json_text"
    j=JSON.generate({s=>[n,true,false,nil,s]})
    [j,JSON.parse(j)]
  when "json_arrays"
    j=JSON.dump([[s,n],[],[nil]])
    [j,JSON.parse(j)]
  when "json_symbols"
    JSON.parse(JSON.generate({"a"=>{s=>n}}),symbolize_names:true)
  when "json_frozen"
    a=JSON.parse(JSON.generate([s,{"b"=>n}]),freeze:true)
    [a.frozen?,a[0].frozen?,a[1].frozen?]
  when "json_ascii"
    JSON.generate(s,ascii_only:true)
  when "json_nesting"
    JSON.parse(JSON.generate([[[s]]]),max_nesting:n)
  when "json_invalid"
    JSON.parse(s)
  when "json_pretty"
    JSON.pretty_generate({s=>[n,{}]})
  end

end
