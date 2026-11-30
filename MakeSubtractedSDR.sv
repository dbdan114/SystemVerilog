`include "DigitSupply.vh"

module MakeSubtractedSDR
(
  output tri SubtractedClock,
  input tri HigherClock,
  input tri LowerClock,
  input wire VPlus,
  input wire VMinus
);
  tri TempHigherClock;
  tri TempLowerClock;

  OpAmpSEO MakeTempHigherClock
  (
    VPlus,
    HigherClock,
    TempHigherClock,
    rVss,
    VMinus
  );

  OpAmpSEO MakeTempLowerClock
  (
    VPlus,
    LowerClock,
    TempLowerClock,
    rVss,
    VMinus
  );

  OpAmpSEO MakeMultipliedClock
  (
    VPlus,
    TempLowerClock,
    SubtractedClock,
    TempHigherClock,
    VMinus
  );
endmodule
