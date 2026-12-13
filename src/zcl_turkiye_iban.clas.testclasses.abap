CLASS ltcl_iban DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    METHODS accepts_valid_ibans FOR TESTING.
    METHODS accepts_spaces_and_lower_case FOR TESTING.
    METHODS rejects_wrong_check_digits FOR TESTING.
    METHODS rejects_another_country FOR TESTING.
    METHODS rejects_a_wrong_length FOR TESTING.
    METHODS rejects_letters_in_the_number FOR TESTING.
    METHODS writes_groups_of_four FOR TESTING.
    METHODS returns_the_bank_code FOR TESTING.
    METHODS no_bank_code_if_not_valid FOR TESTING.

ENDCLASS.


CLASS ltcl_iban IMPLEMENTATION.

  METHOD accepts_valid_ibans.
    cl_abap_unit_assert=>assert_true( zcl_turkiye_iban=>is_valid( 'TR330006100519786457841326' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_iban=>is_valid( 'TR470000000000000000000000' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_iban=>is_valid( 'TR420001000000000000000001' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_iban=>is_valid( 'TR789999999999999999999999' ) ).
  ENDMETHOD.

  METHOD accepts_spaces_and_lower_case.
    cl_abap_unit_assert=>assert_true( zcl_turkiye_iban=>is_valid( 'TR33 0006 1005 1978 6457 8413 26' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_iban=>is_valid( 'tr330006100519786457841326' ) ).
  ENDMETHOD.

  METHOD rejects_wrong_check_digits.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_iban=>is_valid( 'TR340006100519786457841326' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_iban=>is_valid( 'TR330006100519786457841327' ) ).
  ENDMETHOD.

  METHOD rejects_another_country.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_iban=>is_valid( 'DE330006100519786457841326' ) ).
  ENDMETHOD.

  METHOD rejects_a_wrong_length.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_iban=>is_valid( 'TR33000610051978645784132' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_iban=>is_valid( 'TR3300061005197864578413260' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_iban=>is_valid( '' ) ).
  ENDMETHOD.

  METHOD rejects_letters_in_the_number.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_iban=>is_valid( 'TR33000610051978645784132X' ) ).
  ENDMETHOD.

  METHOD writes_groups_of_four.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_iban=>in_groups( 'tr330006100519786457841326' )
      exp = `TR33 0006 1005 1978 6457 8413 26` ).
  ENDMETHOD.

  METHOD returns_the_bank_code.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_iban=>bank_code( 'TR33 0006 1005 1978 6457 8413 26' )
      exp = `00061` ).
  ENDMETHOD.

  METHOD no_bank_code_if_not_valid.
    cl_abap_unit_assert=>assert_initial( zcl_turkiye_iban=>bank_code( 'TR340006100519786457841326' ) ).
  ENDMETHOD.

ENDCLASS.
