# targets: Reline::Unicode.calculate_width Reline::Unicode.common_prefix Reline::Unicode.east_asian_width Reline::Unicode.ed_transpose_words Reline::Unicode.em_backward_word Reline::Unicode.em_big_backward_word Reline::Unicode.em_forward_word Reline::Unicode.em_forward_word_with_capitalization Reline::Unicode.escape_for_print Reline::Unicode.get_mbchar_width Reline::Unicode.get_next_mbchar_size Reline::Unicode.get_prev_mbchar_size Reline::Unicode.safe_encode Reline::Unicode.space_character? Reline::Unicode.split_by_width Reline::Unicode.split_line_by_width Reline::Unicode.strip_non_printing_start_end Reline::Unicode.take_mbchar_range Reline::Unicode.take_range Reline::Unicode.vi_backward_word Reline::Unicode.vi_big_backward_word Reline::Unicode.vi_big_forward_end_word Reline::Unicode.vi_big_forward_word Reline::Unicode.vi_first_print Reline::Unicode.vi_forward_end_word Reline::Unicode.vi_forward_word Reline::Unicode.word_character?
ENV["TERM"] = "dumb"
ENV["INPUTRC"] = File.expand_path("inputrc")
ENV["HOME"] = Dir.pwd
require "reline"
k = Reline::Unicode
s = "a界é"
p [:text, k.calculate_width(s), k.east_asian_width("界".ord), k.get_mbchar_width("é"), k.safe_encode(s, Encoding::UTF_8)]
p [:split, k.split_by_width(s, 3), k.split_line_by_width(s, 2), k.take_range(s, 1, 2), k.take_mbchar_range(s, 1, 2)]
p [:chars, k.get_prev_mbchar_size(s, 4), k.get_next_mbchar_size(s, 1), k.word_character?("a"), k.space_character?(" ")]
p [:escape, k.escape_for_print("ab\tz"), k.strip_non_printing_start_end("a\x01b\x02c"), k.common_prefix(["héllo","hé"]), k.common_prefix([])]
v = "  a-b cd"
p [:em, k.em_forward_word(v, 0), k.em_forward_word_with_capitalization(v, 0), k.em_backward_word(v, v.bytesize), k.em_big_backward_word(v, v.bytesize)]
p [:vi, k.vi_first_print(v), k.vi_forward_word(v, 0), k.vi_forward_end_word(v, 2), k.vi_backward_word(v, v.bytesize)]
p [:big, k.vi_big_forward_word(v, 2), k.vi_big_forward_end_word(v, 2), k.vi_big_backward_word(v, v.bytesize), k.ed_transpose_words(v, 4)]
