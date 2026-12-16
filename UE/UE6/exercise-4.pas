PROGRAM ExerciseFour;

  FUNCTION Trim(str: STRING): STRING;
  CONST
    BLANK: CHAR = ' ';
  VAR
    i: INTEGER;
  BEGIN (* Trim *)
    FOR i := Length(str) DOWNTO 1 DO BEGIN
      IF (str[i] = BLANK) THEN BEGIN
        Delete(str, i, 1);
      END; (* IF *)
    END; (* FOR *)
    Trim := str;
  END; (* Trim *)

BEGIN (* ExerciseFour *)
  WriteLn(Trim('My crazy test string!'));
END. (* ExerciseFour *)