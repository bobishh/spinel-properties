def run_request(fields)
  key, other = fields[2].to_i, fields[3].to_i
  log = []
  h = fields[1] == "one" ? {key => other} : nil
  result = h&.transform_keys((log << :argument; {key => other}))
  [result, log, h]
end
