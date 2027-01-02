# targets: Benchmark::Tms#* Benchmark::Tms#+ Benchmark::Tms#- Benchmark::Tms#/ Benchmark::Tms#add Benchmark::Tms#add! Benchmark::Tms#cstime Benchmark::Tms#cutime Benchmark::Tms#format Benchmark::Tms#label Benchmark::Tms#real Benchmark::Tms#stime Benchmark::Tms#to_a Benchmark::Tms#to_h Benchmark::Tms#to_s Benchmark::Tms#total Benchmark::Tms#utime
require "benchmark"
a=Benchmark::Tms.new(1.0,2.0,3.0,4.0,5.0,"left")
b=Benchmark::Tms.new(0.5,1.0,1.5,2.0,2.5,"right")
p [a.label,a.utime,a.stime,a.cutime,a.cstime,a.real,a.total,a.to_a,a.to_h]
p [a.to_s,a.format("%n %t"),(a+b).to_a,(a-b).to_a,(a*2).to_a,(a/2).to_a]
other=a.add { 1+1 }
p [other.equal?(a),other.real>=a.real,a.add!{ 1+2 }.equal?(a)]
