`include "DigitSupply.vh"

module MakeVoltPN
(
  output V_Plus,
  output V_Minus
);
  tri Neutral;
  DifferentialQBit LinkVddToNeutral
  (
    Vdd,
    Neutral
  );
  DifferentialQBit LinkNeutralToVss
  (
    Neutral,
    Vss
  );
  DifferentialQBit MakeV_Minus
  (
    Vss,
    V_Minus
  );
  DifferentialQBit MakeV_Plus
  (
    V_Plus,
    Vdd
  );
endmodule
