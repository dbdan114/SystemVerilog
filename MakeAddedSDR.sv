`include "DigitSupply.vh"

module MakeAddedSDR
(
  output tri AddedClock,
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
    TempHigherClock,
    AddedClock,
    TempLowerClock,
    VMinus
  );
endmodule
