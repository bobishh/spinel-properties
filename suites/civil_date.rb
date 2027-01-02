require "date"
def run_request(f)
  y = f[1].to_i
  m = f[2].to_i
  d = f[3].to_i
  n = f[4].to_i
  case f[0]
  when "civil_valid"
    [Date.valid_date?(y,m,d),Date.valid_civil?(y,m,d),Date.leap?(y)]
  when "civil_ordinal"
    v=Date.ordinal(y,d*10)
    [v.year,v.month,v.day,v.yday]
  when "civil_commercial"
    v=Date.commercial(y,m*3,d)
    [v.cwyear,v.cweek,v.cwday,v.to_s]
  when "civil_julian"
    v=Date.new(y,m,d)
    [v.jd,Date.jd(v.jd).to_s,v.gregorian?,v.julian?]
  when "civil_step"
    v=Date.new(y,m,d)
    [v.next_day(n).to_s,v.prev_day(n).to_s,(v+n)-v]
  when "civil_shift"
    v=Date.new(y,m,d)
    [(v>>n).to_s,(v<<n).to_s,v.next_month(n).to_s,v.prev_month(n).to_s]
  when "civil_year"
    v=Date.new(y,m,d)
    [v.next_year(n).to_s,v.prev_year(n).to_s]
  when "civil_iso"
    v=Date.new(y,m,d)
    [v.iso8601,Date.iso8601(v.iso8601)==v,v.strftime("%G-%V-%u %j")]
  when "civil_zone"
    v=DateTime.new(y,m,d,23,45,0)
    w=v.new_offset(Rational(n,24))
    [w.to_s,w.offset,w.to_date.to_s,w==v]
  end

end
