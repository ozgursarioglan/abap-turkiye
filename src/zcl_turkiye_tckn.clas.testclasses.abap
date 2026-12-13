CLASS ltcl_tckn DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    METHODS accepts_valid_numbers FOR TESTING.
    METHODS accepts_a_character_field FOR TESTING.
    METHODS rejects_a_wrong_tenth_digit FOR TESTING.
    METHODS rejects_a_wrong_last_digit FOR TESTING.
    METHODS rejects_a_leading_zero FOR TESTING.
    METHODS rejects_a_wrong_length FOR TESTING.
    METHODS rejects_other_characters FOR TESTING.

ENDCLASS.


CLASS ltcl_tckn IMPLEMENTATION.

  METHOD accepts_valid_numbers.
    cl_abap_unit_assert=>assert_true( zcl_turkiye_tckn=>is_valid( '10000000146' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_tckn=>is_valid( '12345678950' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_tckn=>is_valid( '19090909018' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_tckn=>is_valid( '99999999990' ) ).
  ENDMETHOD.

  METHOD accepts_a_character_field.
    DATA field TYPE c LENGTH 20.
    field = '10000000146'.
    cl_abap_unit_assert=>assert_true( zcl_turkiye_tckn=>is_valid( field ) ).
  ENDMETHOD.

  METHOD rejects_a_wrong_tenth_digit.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '10000000136' ) ).
  ENDMETHOD.

  METHOD rejects_a_wrong_last_digit.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '10000000147' ) ).
  ENDMETHOD.

  METHOD rejects_a_leading_zero.
    " The check digits of this number are right, so only the first digit
    " makes it invalid.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '01234567840' ) ).
  ENDMETHOD.

  METHOD rejects_a_wrong_length.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '1000000014' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '100000001460' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '' ) ).
  ENDMETHOD.

  METHOD rejects_other_characters.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '1000000014A' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_tckn=>is_valid( '100 0000146' ) ).
  ENDMETHOD.

ENDCLASS.
