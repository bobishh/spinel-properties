# targets: NKF.guess NKF.nkf
require "nkf"
["","plain","café"].each { |s| p [NKF.guess(s),NKF.nkf("-Ww",s).bytes] }
