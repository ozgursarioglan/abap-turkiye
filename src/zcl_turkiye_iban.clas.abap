CLASS zcl_turkiye_iban DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    "! Checks a Turkish IBAN: TR, two check digits and 22 more digits,
    "! with the check digits matching (ISO 13616, modulo 97). Spaces and
    "! lower case letters are accepted.
    CLASS-METHODS is_valid
      IMPORTING
        iban          TYPE csequence
      RETURNING
        VALUE(result) TYPE abap_bool.

    "! Removes spaces and turns the letters into upper case.
    CLASS-METHODS compact
      IMPORTING
        iban          TYPE csequence
      RETURNING
        VALUE(result) TYPE string.

    "! Writes the IBAN in groups of four, as it is printed on documents.
    CLASS-METHODS in_groups
      IMPORTING
        iban          TYPE csequence
      RETURNING
        VALUE(result) TYPE string.

    "! Returns the five-digit bank code, or nothing if the IBAN is not valid.
    CLASS-METHODS bank_code
      IMPORTING
        iban          TYPE csequence
      RETURNING
        VALUE(result) TYPE string.

ENDCLASS.


CLASS zcl_turkiye_iban IMPLEMENTATION.

  METHOD is_valid.
    DATA: text       TYPE string,
          rearranged TYPE string,
          position   TYPE i,
          digit      TYPE i,
          remainder  TYPE i.

    text = compact( iban ).
    IF strlen( text ) <> 26.
      RETURN.
    ENDIF.
    IF text(2) <> 'TR' OR text+2 CN '0123456789'.
      RETURN.
    ENDIF.

    " The first four characters move to the end, and T and R count as
    " 29 and 27.
    CONCATENATE text+4 '2927' text+2(2) INTO rearranged.
    DO strlen( rearranged ) TIMES.
      position = sy-index - 1.
      digit = rearranged+position(1).
      remainder = ( remainder * 10 + digit ) MOD 97.
    ENDDO.

    IF remainder = 1.
      result = abap_true.
    ENDIF.
  ENDMETHOD.

  METHOD compact.
    result = replace( val  = iban
                      sub  = ` `
                      with = ``
                      occ  = 0 ).
    " Only the two letters of the country code: to_upper( ) follows the
    " logon language.
    result = translate( val  = result
                        from = `tr`
                        to   = `TR` ).
  ENDMETHOD.

  METHOD in_groups.
    DATA: text     TYPE string,
          position TYPE i,
          length   TYPE i,
          rest     TYPE i.

    text = compact( iban ).
    rest = strlen( text ).
    WHILE rest > 0.
      length = 4.
      IF rest < 4.
        length = rest.
      ENDIF.
      IF position = 0.
        result = text(length).
      ELSE.
        CONCATENATE result text+position(length) INTO result SEPARATED BY space.
      ENDIF.
      position = position + length.
      rest = rest - length.
    ENDWHILE.
  ENDMETHOD.

  METHOD bank_code.
    DATA text TYPE string.

    IF is_valid( iban ) = abap_false.
      RETURN.
    ENDIF.
    text = compact( iban ).
    result = text+4(5).
  ENDMETHOD.

ENDCLASS.
