`include "DigitSupply.vh"

module Make1HzSDR
(
  output tri Clock1Hz,
  input wire VPlus,
  input wire VMinus,
  input wire Logic0,
  input wire Logic1
);
  wire bit0 = 1'b0;
  wire bitx = 1'bx;
  tri Temp1Hz1;
  tri Temp1Hz2;

  OpAmpSEO MakeTemp1Hz1
  (
    VPlus,
    bitx,
    Temp1Hz1,
    bit0,
    VMinus
  );

  DifferentialQBit MakeTemp1Hz2
  (
    Temp1Hz2,
    Temp1Hz1
  );
  
  _buf MakeClock1Hz
  (
    Clock1Hz,
    Logic0,
    Logic1,
    Temp1Hz2
  );

endmodule
