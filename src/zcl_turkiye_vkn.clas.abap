CLASS zcl_turkiye_vkn DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    "! Checks the form of a Turkish tax number (vergi kimlik numarası):
    "! 10 digits, the last one calculated from the first nine. It does not
    "! tell whether the number was ever issued.
    CLASS-METHODS is_valid
      IMPORTING
        vkn           TYPE csequence
      RETURNING
        VALUE(result) TYPE abap_bool.

ENDCLASS.


CLASS zcl_turkiye_vkn IMPLEMENTATION.

  METHOD is_valid.
    DATA: digits   TYPE string,
          place    TYPE i,
          position TYPE i,
          digit    TYPE i,
          shifted  TYPE i,
          weighted TYPE i,
          power    TYPE i,
          total    TYPE i,
          expected TYPE i.

    digits = vkn.
    IF strlen( digits ) <> 10 OR digits CN '0123456789'.
      RETURN.
    ENDIF.

    " The weight of the first digit is 2 to the power of 9, and it halves
    " with every digit.
    power = 512.
    DO 9 TIMES.
      place = sy-index.
      position = place - 1.
      digit = digits+position(1).
      shifted = ( digit + 10 - place ) MOD 10.
      weighted = ( shifted * power ) MOD 9.
      IF shifted <> 0 AND weighted = 0.
        weighted = 9.
      ENDIF.
      total = total + weighted.
      power = power DIV 2.
    ENDDO.

    expected = ( 10 - total MOD 10 ) MOD 10.
    digit = digits+9(1).
    IF digit = expected.
      result = abap_true.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
