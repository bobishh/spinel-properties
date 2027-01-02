# targets: BigDecimal.double_fig BigDecimal.interpret_loosely BigDecimal.limit BigDecimal.mode BigDecimal.save_exception_mode BigDecimal.save_limit BigDecimal.save_rounding_mode
require "bigdecimal"
p [:config, BigDecimal.double_fig, BigDecimal.limit, BigDecimal.mode(BigDecimal::ROUND_MODE)]
p [:parse, BigDecimal.interpret_loosely("12.3tail"), BigDecimal.interpret_loosely("oops")]
BigDecimal.save_limit do
  BigDecimal.limit(3)
  p [:limit, BigDecimal.limit, BigDecimal("1.23") * BigDecimal("1.23")]
end
BigDecimal.save_rounding_mode do
  BigDecimal.mode(BigDecimal::ROUND_MODE, BigDecimal::ROUND_DOWN)
  p [:round, BigDecimal.mode(BigDecimal::ROUND_MODE), BigDecimal("1.9").round]
end
BigDecimal.save_exception_mode do
  BigDecimal.mode(BigDecimal::EXCEPTION_ZERODIVIDE, true)
  begin
    p [:division, BigDecimal("1") / 0]
  rescue FloatDomainError => e
    p [:division, e.class]
  end
end
p [:restored, BigDecimal.limit, BigDecimal.mode(BigDecimal::ROUND_MODE), BigDecimal("1") / 0]
