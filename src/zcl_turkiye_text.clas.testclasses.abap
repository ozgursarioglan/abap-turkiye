CLASS ltcl_text DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    METHODS upper_keeps_the_dot_on_i FOR TESTING.
    METHODS upper_turns_dotless_i_into_i FOR TESTING.
    METHODS upper_of_the_other_letters FOR TESTING.
    METHODS lower_turns_i_into_dotless_i FOR TESTING.
    METHODS lower_removes_the_dot_from_i FOR TESTING.
    METHODS lower_of_the_other_letters FOR TESTING.
    METHODS digits_and_signs_stay FOR TESTING.

ENDCLASS.


CLASS ltcl_text IMPLEMENTATION.

  METHOD upper_keeps_the_dot_on_i.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_text=>upper( `izmir` )
      exp = `İZMİR` ).
  ENDMETHOD.

  METHOD upper_turns_dotless_i_into_i.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_text=>upper( `ısparta` )
      exp = `ISPARTA` ).
  ENDMETHOD.

  METHOD upper_of_the_other_letters.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_text=>upper( `şağ üç öç` )
      exp = `ŞAĞ ÜÇ ÖÇ` ).
  ENDMETHOD.

  METHOD lower_turns_i_into_dotless_i.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_text=>lower( `ISPARTA` )
      exp = `ısparta` ).
  ENDMETHOD.

  METHOD lower_removes_the_dot_from_i.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_text=>lower( `İZMİR` )
      exp = `izmir` ).
  ENDMETHOD.

  METHOD lower_of_the_other_letters.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_text=>lower( `ŞAĞ ÜÇ ÖÇ` )
      exp = `şağ üç öç` ).
  ENDMETHOD.

  METHOD digits_and_signs_stay.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_text=>upper( `no: 12/b` )
      exp = `NO: 12/B` ).
  ENDMETHOD.

ENDCLASS.
