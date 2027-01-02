def run_request(f)
  op = f[1]
  s = decode_string(f[2])
  case f[0]
  when "cluster_walk"
    log = []
    if op == "direct"
      s.each_grapheme_cluster { |g| log << g.bytes }
    else
      s.each_grapheme_cluster.each { |g| log << g.bytes }
    end
    [log, s.grapheme_clusters.map { |g| g.bytes }]
  when "codepoint_walk"
    text = (op == "bff" ? s.b : s) + decode_string(op)
    log = []
    result = begin
      text.each_codepoint { |cp| log << cp }
      text.codepoints
    rescue StandardError => e
      e.class.name.to_sym
    end
    [result, log]
  when "fold_compare"
    other = case op
            when "same" then s.dup
            when "lower" then s.downcase
            when "binary" then s.b
            else decode_string(f[3])
            end
    [s.casecmp(other), s.casecmp?(other), other.casecmp(s)]
  when "case_options"
    changed = case op
              when "fold" then s.downcase!(:fold)
              when "turkic" then s.upcase!(:turkic)
              when "swap" then s.swapcase!(:ascii)
              when "capitalize" then s.capitalize!
              else s.downcase!(:ascii)
              end
    [changed.nil?, encoded_result(s)]
  when "normal_form"
    form = op.to_sym
    before = s.unicode_normalized?(form)
    result = s.unicode_normalize!(form)
    [before, result.equal?(s), s.unicode_normalized?(form), encoded_result(s)]
  when "line_chunks"
    sep = case op
          when "nil" then nil
          when "empty" then ""
          when "lf" then "\n"
          else "é"
          end
    chomp = f[3] == "chomp"
    log = []
    result = s.each_line(sep, chomp: chomp) { |line| log << line.bytes }
    [result.equal?(s), log, s.lines(sep, chomp: chomp).map { |line| line.bytes }]
  when "dump_restore"
    text = (op == "bff" ? s.b : s) + decode_string(op)
    dumped = text.dump
    [encoded_result(dumped), encoded_result(dumped.undump)]
  end
end
