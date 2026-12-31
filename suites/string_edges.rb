class ScrubArgument
  def initialize(log, mode, text)
    log << :argument
    @log = log
    @mode = mode
    @text = text
  end

  def to_str
    @log << :convert
    raise "conversion" if @mode == "raise"
    @mode == "bad" ? 1 : @text
  end
end

def scrub_argument(op, text, replacement)
  log = []
  text.valid_encoding? if op == "known"
  answer = begin
    result = if op == "bang"
               text.scrub!(ScrubArgument.new(log, op, replacement))
             else
               text.scrub(ScrubArgument.new(log, op, replacement))
             end
    result && encoded_result(result)
  rescue StandardError => e
    e.class.name.to_sym
  end
  [log, answer, encoded_result(text)]
end

def copy_scan(op, text, replacement)
  # Only the checked branch may observe validity before scrub.
  text.valid_encoding? if op == "checked"
  case op
  when "clone", "checked" then text = text.freeze.clone
  when "dup" then text = text.freeze.dup
  when "miss" then text.gsub!("Z") { "X" }
  when "binary_miss" then text.gsub!("Z".b) { "X" }
  end
  encoded_result(text.scrub(replacement))
end

def append_guard(op, text, value)
  text.freeze unless op == "mutable"
  boxed = [text, 1][op == "boxed" ? 0 : 1]
  answer = begin
    case op
    when "concat" then text.concat(value)
    when "boxed" then boxed << value
    else text << value
    end
    :ok
  rescue StandardError => e
    e.class.name.to_sym
  end
  [answer, encoded_result(text)]
end

def first_join(op, a, b, sep)
  case op
  when "flat" then [a, b].join(sep)
  when "ascii" then [a.force_encoding("US-ASCII"), b].join(sep)
  when "ascii_tail" then [a, b.force_encoding("US-ASCII")].join(sep)
  when "nested" then [[a], b].join(sep)
  when "nil" then [nil, a, b].join(sep)
  when "numeric" then [1, a, b].join(sep)
  end
end

def run_request(f)
  op = f[1]
  s = decode_string(f[2])
  case f[0]
  when "escape_label"
    s.force_encoding("US-ASCII") if op == "ascii"
    result = op == "quote" ? Regexp.quote(s) : Regexp.escape(s)
    [encoded_result(result), result.equal?(s), encoded_result(s)]
  when "first_join"
    encoded_result(first_join(op, s, decode_string(f[3]), decode_string(f[4])))
  when "sub_tail"
    replacement = decode_string(f[3])
    result = case op
             when "sub" then s.sub(/x/) { replacement }
             when "gsub" then s.gsub(/x/) { replacement }
             when "lookahead" then s.gsub(/(?=x)/) { replacement }
             when "stored" then s.gsub(/x/).each { replacement }
             end
    encoded_result(result)
  when "complement"
    from = decode_string(f[3])
    to = decode_string(f[4])
    changed = case op
              when "tr" then s.tr(from, to)
              when "tr_s" then s.tr_s(from, to)
              when "tr!" then s.tr!(from, to)
              when "tr_s!" then s.tr_s!(from, to)
              end
    [changed && encoded_result(changed), encoded_result(s)]
  when "append_guard" then append_guard(op, s, decode_string(f[3]))
  when "scrub_argument" then scrub_argument(op, s, decode_string(f[3]))
  when "copy_scan" then copy_scan(op, s, decode_string(f[3]))
  end
end
