require "strscan"

def scan_state(s)
  [s.pos, s.matched?, s.matched_size, s.matched, s.rest_size]
end

def run_request(f)
  op = f[1]
  s = StringScanner.new(decode_string(f[2]))
  case f[0]
  when "scan_look"
    pattern = op == "letter" ? /[ab]+/ : op == "number" ? /[0-9]+/ : /é/
    look = s.check(pattern)
    before = scan_state(s)
    [look, before, s.match?(pattern), s.scan(pattern), scan_state(s)]
  when "scan_search"
    pattern = op == "digit" ? /1/ : op == "word" ? /ab/ : /\n/
    found = s.exist?(pattern)
    checked = s.check_until(pattern)
    before = scan_state(s)
    [found, checked, before, s.skip_until(pattern), scan_state(s)]
  when "scan_undo"
    value = s.scan_until(op == "miss" ? /z/ : /a/)
    previous = scan_state(s)
    status = begin
      s.unscan
      s.unscan if op == "twice"
      :ok
    rescue StandardError => e
      e.class.name.to_sym
    end
    [value, previous, status, scan_state(s)]
  when "scan_bytes"
    before = [s.peek(2).bytes, s.peek_byte, s.pos]
    value = op == "byte" ? s.get_byte : s.getch
    [before, value && encoded_result(value), s.pos, s.rest.bytes]
  when "scan_reset"
    if op == "terminate"
      s.terminate
    else
      s.scan(/.*/m)
    end
    before = [s.eos?, scan_state(s)]
    s.concat("!")
    next_state = [s.eos?, s.rest, s.pos]
    s.reset
    [before, next_state, scan_state(s)]
  when "scan_groups"
    if op == "optional"
      s.scan(/(?<letter>a)(?<digit>1)?/)
    else
      s.scan(/(?<letter>[ab]+)(?<digit>[0-9]*)/)
    end
    [s.captures, s.named_captures, s[:digit], s.values_at(0, 1, 2, -1, 4)]
  when "scan_full"
    advance = f[3] == "true"
    string = f[4] == "true"
    result = if op == "scan"
               s.scan_full(/a1?/, advance, string)
             else
               s.search_full(/a1?/, advance, string)
             end
    [result, scan_state(s)]
  end
end
