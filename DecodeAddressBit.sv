module DecodeAddressBit
(
  output tri [1:0] DecodedSelect,
  input tri ChipSelect,
  input tri AddressBit,
  input wire Logic0,
  input wire Logic1
);
  and_nB_to_A IfAddresBitIs0
  (
    DecodedSelect[0],
    Logic0,
    Logic1,
    ChipSelect,
    AddressBit
  );
  and_B_to_A IfAddresBitIs1
  (
    DecodedSelect[1],
    Logic0,
    Logic1,
    ChipSelect,
    AddressBit
  );
endmodule
