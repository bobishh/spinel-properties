# targets: Net::IMAP::NumValidator.coerce_mod_sequence_value Net::IMAP::NumValidator.coerce_mod_sequence_valzer Net::IMAP::NumValidator.coerce_number Net::IMAP::NumValidator.coerce_number64 Net::IMAP::NumValidator.coerce_nz_number Net::IMAP::NumValidator.coerce_nz_number64 Net::IMAP::NumValidator.ensure_mod_sequence_value Net::IMAP::NumValidator.ensure_mod_sequence_valzer Net::IMAP::NumValidator.ensure_number Net::IMAP::NumValidator.ensure_number64 Net::IMAP::NumValidator.ensure_nz_number Net::IMAP::NumValidator.ensure_nz_number64 Net::IMAP::NumValidator.valid_mod_sequence_value? Net::IMAP::NumValidator.valid_mod_sequence_valzer? Net::IMAP::NumValidator.valid_number64? Net::IMAP::NumValidator.valid_number? Net::IMAP::NumValidator.valid_nz_number64? Net::IMAP::NumValidator.valid_nz_number?
require "net/imap"
k = Net::IMAP::NumValidator
[0, 1, 4294967296].each do |n|
  p [:limits, n, k.valid_number?(n), k.valid_nz_number?(n), k.valid_number64?(n), k.valid_nz_number64?(n), k.valid_mod_sequence_value?(n), k.valid_mod_sequence_valzer?(n)]
end
p [:coerce, k.coerce_number(0), k.coerce_nz_number(1), k.coerce_number64(2), k.coerce_nz_number64(3), k.coerce_mod_sequence_value(4), k.coerce_mod_sequence_valzer(0)]
p [:valid, k.ensure_number(0), k.ensure_nz_number(1), k.ensure_number64(2), k.ensure_nz_number64(3), k.ensure_mod_sequence_value(4), k.ensure_mod_sequence_valzer(0)]
begin
  k.ensure_nz_number(0)
rescue StandardError => e
  p [:zero, e.class]
end
