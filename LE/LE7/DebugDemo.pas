(* DebugDemo:                                                SWa, 2026-11-21 *)
(* ----------                                                                *)
(* Program with some intentional bugs which should be found and fixed with   *)
(* the help of the debugger.                                                 *)
(* Expected output:                                                          *)
(*   values:    -7   -3  -12   -5   -9                                       *)
(*   maximum:   -3                                                           *)
(*   average:  -7.20                                                         *)
(*   reversed:  -9   -5  -12   -3   -7                                       *)
(* ========================================================================= *)
PROGRAM DebugDemo;

  CONST
    SIZE = 5;

  TYPE
    IntArray = ARRAY[1..SIZE] OF INTEGER;

  PROCEDURE WriteArray(caption: STRING; a: IntArray; n: INTEGER);
    VAR
      i: INTEGER;
  BEGIN (* WriteArray *)
    Write(caption);
    FOR i := 1 TO n DO BEGIN
      Write(a[i]:5);
    END; (* FOR *)
    WriteLn;
  END; (* WriteArray *)

  FUNCTION Maximum(a: IntArray; n: INTEGER): INTEGER;
    VAR
      i, max: INTEGER;
  BEGIN (* Maximum *)
    IF (n <= 0 ) THEN BEGIN
      WriteLn('Error: Array is empty!');
      HALT;
    END; (* IF *)

    max := a[1];
    FOR i := 1 TO n DO BEGIN
      IF (a[i] > max) THEN BEGIN
        max := a[i];
      END; (* IF *)
    END; (* FOR *)
    Maximum := max;
  END; (* Maximum *)

  FUNCTION Average(a: IntArray; n: INTEGER): REAL;
    VAR
      i, sum: INTEGER;
  BEGIN (* Average *)
    sum := 0;
    FOR i := 1 TO n DO BEGIN
      sum := sum + a[i];
    END; (* FOR *)
    Average := sum / n;
  END; (* Average *)

  PROCEDURE Swap(VAR x, y: INTEGER);
    VAR
      h: INTEGER;
  BEGIN (* Swap *)
    h := x;
    x := y;
    y := h;
  END; (* Swap *)

  PROCEDURE Reverse(VAR a: IntArray; n: INTEGER);
    VAR
      i: INTEGER;
  BEGIN (* Reverse *)
    FOR i := 1 TO n DIV 2 DO BEGIN
      Swap(a[i], a[n - i + 1]);
    END; (* FOR *)
  END; (* Reverse *)

  CONST
    DATA: IntArray = (-7, -3, -12, -5, -9);

  VAR
    a: IntArray;

BEGIN (* DebugDemo *)
  a := DATA;
  WriteArray('values:   ', a, SIZE);
  WriteLn('maximum:  ', Maximum(a, SIZE):5);
  WriteLn('average:  ', Average(a, SIZE):5:2);
  Reverse(a, SIZE);
  WriteArray('reversed: ', a, SIZE);
  WriteLn;
END. (* DebugDemo *)
