CLASS ltcl_vkn DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    METHODS accepts_valid_numbers FOR TESTING.
    METHODS rejects_a_wrong_check_digit FOR TESTING.
    METHODS rejects_a_wrong_length FOR TESTING.
    METHODS rejects_other_characters FOR TESTING.

ENDCLASS.


CLASS ltcl_vkn IMPLEMENTATION.

  METHOD accepts_valid_numbers.
    cl_abap_unit_assert=>assert_true( zcl_turkiye_vkn=>is_valid( '1234567890' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_vkn=>is_valid( '9876543217' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_vkn=>is_valid( '1000000000' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_vkn=>is_valid( '0000000001' ) ).
    cl_abap_unit_assert=>assert_true( zcl_turkiye_vkn=>is_valid( '9999999994' ) ).
  ENDMETHOD.

  METHOD rejects_a_wrong_check_digit.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_vkn=>is_valid( '1234567891' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_vkn=>is_valid( '1111111111' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_vkn=>is_valid( '0000000000' ) ).
  ENDMETHOD.

  METHOD rejects_a_wrong_length.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_vkn=>is_valid( '123456789' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_vkn=>is_valid( '12345678901' ) ).
    cl_abap_unit_assert=>assert_false( zcl_turkiye_vkn=>is_valid( '' ) ).
  ENDMETHOD.

  METHOD rejects_other_characters.
    cl_abap_unit_assert=>assert_false( zcl_turkiye_vkn=>is_valid( '123456789O' ) ).
  ENDMETHOD.

ENDCLASS.
