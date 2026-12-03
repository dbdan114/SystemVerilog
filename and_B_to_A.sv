module and_B_to_A
(
  output tri outputData,
  input wire Logic0,
  input wire Logic1,
  input tri A,
  input tri B
);
  tri TempData;
  pmos For0
  (
    TempData,
    Logic0,
    B
  );
  nmos For1
  (
    TempData,
    A,
    B
  );
  _buf GetTempData
  (
    outputData,
    Logic0,
    Logic1,
    TempData
  );
  endmodule
