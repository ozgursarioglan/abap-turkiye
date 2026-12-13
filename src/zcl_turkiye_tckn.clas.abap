CLASS zcl_turkiye_tckn DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    "! Checks the form of a Turkish identity number (T.C. kimlik numarası):
    "! 11 digits, the first one not 0, the last two calculated from the
    "! first nine. It does not tell whether the number was ever issued.
    CLASS-METHODS is_valid
      IMPORTING
        tckn          TYPE csequence
      RETURNING
        VALUE(result) TYPE abap_bool.

ENDCLASS.


CLASS zcl_turkiye_tckn IMPLEMENTATION.

  METHOD is_valid.
    DATA: digits   TYPE string,
          position TYPE i,
          digit    TYPE i,
          odd_sum  TYPE i,
          even_sum TYPE i,
          tenth    TYPE i,
          eleventh TYPE i.

    digits = tckn.
    IF strlen( digits ) <> 11 OR digits CN '0123456789' OR digits(1) = '0'.
      RETURN.
    ENDIF.

    DO 9 TIMES.
      position = sy-index - 1.
      digit = digits+position(1).
      IF sy-index MOD 2 = 1.
        odd_sum = odd_sum + digit.
      ELSE.
        even_sum = even_sum + digit.
      ENDIF.
    ENDDO.

    tenth = ( odd_sum * 7 - even_sum ) MOD 10.
    eleventh = ( odd_sum + even_sum + tenth ) MOD 10.

    digit = digits+9(1).
    IF digit <> tenth.
      RETURN.
    ENDIF.
    digit = digits+10(1).
    IF digit = eleventh.
      result = abap_true.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
