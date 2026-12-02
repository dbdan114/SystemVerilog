`include "DigitSupply.vh"

module MakeMultipliedSDR
(
  output tri MultipliedClock,
  input tri HigherClock,
  input tri LowerClock,
  input wire VPlus,
  input wire VMinus
);
  wire bit0 = 1'b0;
  tri TempHigherClock;
  tri TempLowerClock;

  OpAmpSEO MakeTempHigherClock
  (
    VPlus,
    HigherClock,
    TempHigherClock,
    bit0,
    VMinus
  );

  OpAmpSEO MakeTempLowerClock
  (
    VPlus,
    LowerClock,
    TempLowerClock,
    bit0,
    VMinus
  );

  OpAmpSEO MakeMultipliedClock
  (
    VPlus,
    TempHigherClock,
    MultipliedClock,
    TempLowerClock,
    VMinus
  );
endmodule
