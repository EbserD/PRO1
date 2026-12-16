PROGRAM Kurztest03;
  TYPE
    IntArray = ARRAY [1..10] OF INTEGER;
  CONST
    MAX_ARRAY_LENGTH = 10;
    TEST_ARRAY: IntArray = (1, 10, 20, 10, 10, 43, 9, 9, 6, 13);

  PROCEDURE DeleteDuplicates(VAR arr: IntArray; VAR arrayLength: INTEGER);
  VAR
    i, j, k: INTEGER;
  BEGIN (* DeleteDuplicates *)
    FOR i := 1 TO arrayLength DO BEGIN
      FOR j := i + 1 TO arrayLength DO BEGIN
        WHILE (arr[i] = arr[j]) DO BEGIN
          FOR k := j TO arrayLength - 1 DO BEGIN
            arr[k] := arr[k + 1];
          END; (* FOR *)
          arrayLength := arrayLength - 1;
        END; (* IF *)
      END; (* FOR *)
    END; (* FOR *)
  END; (* DeleteDuplicates *)

  PROCEDURE DeleteDuplicates2(VAR arr: IntArray; VAR arrayLength: INTEGER);
    FUNCTION Includes(arr: IntArray: arrLength, value: INTEGER): BOOLEAN;
      VAR
        notFound: BOOLEAN;
        i: INTEGER;
    BEGIN (* Includes *)
      notFound := true;
      WHILE (notFound) DO BEGIN
        found := arr[i] = value;
        i := i + 1;
      END; (* WHILE *)
    END; (* Includes *)
  VAR
    tmpArr: IntArray;
    tmpArrLength: INTEGER;
  BEGIN (* DeleteDuplicates *)
    FOR i := 1 TO arrayLength DO BEGIN
      FOR j := i + 1 TO arrayLength DO BEGIN
        WHILE (arr[i] = arr[j]) DO BEGIN
          FOR k := j TO arrayLength - 1 DO BEGIN
            arr[k] := arr[k + 1];
          END; (* FOR *)
          arrayLength := arrayLength - 1;
        END; (* IF *)
      END; (* FOR *)
    END; (* FOR *)
  END; (* DeleteDuplicates *)

  PROCEDURE PrintArray(arr: IntArray; arrayLength: INTEGER);
  VAR
    i: INTEGER;
  BEGIN (* PrintArray *)
    FOR i := 1 TO arrayLength DO BEGIN
      Write(arr[i], ', ');
    END; (* FOR *)
    WriteLn;
  END; (* PrintArray *)

  VAR
    arrayLength: INTEGER;
BEGIN (* Kurztest03 *)
  arrayLength := 10;

  PrintArray(TEST_ARRAY, arrayLength);
  DeleteDuplicates(TEST_ARRAY, arrayLength);
  PrintArray(TEST_ARRAY, arrayLength);
END. (* Kurztest03 *)