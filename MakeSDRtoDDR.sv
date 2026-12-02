`include "DigitSupply.vh"

module MakeSDRtoDDR
(
  input tri Clock,
  output tri ClockP,
  output tri ClockN,
  inout tri Vplus,
  inout tri Vminus
);
  wire bit1 = 1'b1;
  OpAmpDO MakeClockPN
  (
    Vplus,
    bit1,
    ClockP,
    ClockN,
    Clock,
    Vminus
);
endmodule
