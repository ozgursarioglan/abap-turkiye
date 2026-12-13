CLASS ltcl_number DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    METHODS check
      IMPORTING
        value TYPE i
        exp   TYPE string.

    METHODS zero FOR TESTING.
    METHODS up_to_ninety_nine FOR TESTING.
    METHODS hundreds FOR TESTING.
    METHODS thousands FOR TESTING.
    METHODS millions_and_more FOR TESTING.
    METHODS beyond_the_integer_range FOR TESTING.
    METHODS joined_with_capitals FOR TESTING.
    METHODS negative FOR TESTING.
    METHODS decimals_are_dropped FOR TESTING.

ENDCLASS.


CLASS ltcl_number IMPLEMENTATION.

  METHOD check.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value )
      exp = exp ).
  ENDMETHOD.

  METHOD zero.
    check( value = 0
           exp   = `sıfır` ).
  ENDMETHOD.

  METHOD up_to_ninety_nine.
    check( value = 1
           exp   = `bir` ).
    check( value = 10
           exp   = `on` ).
    check( value = 11
           exp   = `on bir` ).
    check( value = 21
           exp   = `yirmi bir` ).
    check( value = 99
           exp   = `doksan dokuz` ).
  ENDMETHOD.

  METHOD hundreds.
    check( value = 100
           exp   = `yüz` ).
    check( value = 101
           exp   = `yüz bir` ).
    check( value = 110
           exp   = `yüz on` ).
    check( value = 200
           exp   = `iki yüz` ).
    check( value = 999
           exp   = `dokuz yüz doksan dokuz` ).
  ENDMETHOD.

  METHOD thousands.
    check( value = 1000
           exp   = `bin` ).
    check( value = 1001
           exp   = `bin bir` ).
    check( value = 1100
           exp   = `bin yüz` ).
    check( value = 2000
           exp   = `iki bin` ).
    check( value = 10000
           exp   = `on bin` ).
    check( value = 100000
           exp   = `yüz bin` ).
  ENDMETHOD.

  METHOD millions_and_more.
    check( value = 1000000
           exp   = `bir milyon` ).
    check( value = 1001000
           exp   = `bir milyon bin` ).
    check( value = 1234567
           exp   = `bir milyon iki yüz otuz dört bin beş yüz altmış yedi` ).
    check( value = 1000000000
           exp   = `bir milyar` ).
    check( value = 2000000001
           exp   = `iki milyar bir` ).
  ENDMETHOD.

  METHOD beyond_the_integer_range.
    DATA value TYPE p LENGTH 16 DECIMALS 0.

    value = '5000000000000'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value )
      exp = `beş trilyon` ).

    value = '999999999999999'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value = value
                                          joined = abap_true )
      exp = `DokuzYüzDoksanDokuzTrilyonDokuzYüzDoksanDokuzMilyar` &&
            `DokuzYüzDoksanDokuzMilyonDokuzYüzDoksanDokuzBinDokuzYüzDoksanDokuz` ).

    value = '7000000000000000000'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value )
      exp = `yedi kentilyon` ).
  ENDMETHOD.

  METHOD joined_with_capitals.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value  = 1234567
                                          joined = abap_true )
      exp = `BirMilyonİkiYüzOtuzDörtBinBeşYüzAltmışYedi` ).
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value  = 0
                                          joined = abap_true )
      exp = `Sıfır` ).
  ENDMETHOD.

  METHOD negative.
    check( value = -42
           exp   = `eksi kırk iki` ).
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value  = -1000
                                          joined = abap_true )
      exp = `EksiBin` ).
  ENDMETHOD.

  METHOD decimals_are_dropped.
    DATA value TYPE p LENGTH 7 DECIMALS 2.

    value = '12.99'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>number( value )
      exp = `on iki` ).
  ENDMETHOD.

ENDCLASS.


CLASS ltcl_amount DEFINITION FOR TESTING RISK LEVEL HARMLESS DURATION SHORT FINAL.

  PRIVATE SECTION.
    TYPES ty_amount TYPE p LENGTH 7 DECIMALS 2.

    METHODS check
      IMPORTING
        value TYPE ty_amount
        exp   TYPE string.

    METHODS lira_and_kurus FOR TESTING.
    METHODS no_kurus FOR TESTING.
    METHODS only_kurus FOR TESTING.
    METHODS zero FOR TESTING.
    METHODS joined_with_capitals FOR TESTING.
    METHODS another_currency FOR TESTING.
    METHODS negative FOR TESTING.
    METHODS rounds_to_two_decimals FOR TESTING.
    METHODS accepts_an_integer FOR TESTING.

ENDCLASS.


CLASS ltcl_amount IMPLEMENTATION.

  METHOD check.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value )
      exp = exp ).
  ENDMETHOD.

  METHOD lira_and_kurus.
    check( value = '1234.56'
           exp   = `bin iki yüz otuz dört Türk lirası elli altı kuruş` ).
    check( value = '1.01'
           exp   = `bir Türk lirası bir kuruş` ).
    check( value = '100.10'
           exp   = `yüz Türk lirası on kuruş` ).
  ENDMETHOD.

  METHOD no_kurus.
    check( value = '2500.00'
           exp   = `iki bin beş yüz Türk lirası` ).
  ENDMETHOD.

  METHOD only_kurus.
    check( value = '0.50'
           exp   = `elli kuruş` ).
    check( value = '0.05'
           exp   = `beş kuruş` ).
  ENDMETHOD.

  METHOD zero.
    check( value = 0
           exp   = `sıfır Türk lirası` ).
  ENDMETHOD.

  METHOD joined_with_capitals.
    DATA value TYPE ty_amount.

    value = '1234.56'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value  = value
                                          joined = abap_true )
      exp = `BinİkiYüzOtuzDörtTL ElliAltıKr` ).

    value = '0.75'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value  = value
                                          joined = abap_true )
      exp = `YetmişBeşKr` ).
  ENDMETHOD.

  METHOD another_currency.
    DATA value TYPE ty_amount.

    value = '250.40'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value   = value
                                          unit    = `avro`
                                          subunit = `sent` )
      exp = `iki yüz elli avro kırk sent` ).
  ENDMETHOD.

  METHOD negative.
    check( value = '-15.20'
           exp   = `eksi on beş Türk lirası yirmi kuruş` ).
  ENDMETHOD.

  METHOD rounds_to_two_decimals.
    DATA value TYPE p LENGTH 8 DECIMALS 3.

    value = '10.005'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value )
      exp = `on Türk lirası bir kuruş` ).

    value = '0.994'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value )
      exp = `doksan dokuz kuruş` ).

    value = '0.995'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value )
      exp = `bir Türk lirası` ).

    value = '-0.004'.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value )
      exp = `sıfır Türk lirası` ).
  ENDMETHOD.

  METHOD accepts_an_integer.
    DATA value TYPE i.

    value = 75.
    cl_abap_unit_assert=>assert_equals(
      act = zcl_turkiye_in_words=>amount( value )
      exp = `yetmiş beş Türk lirası` ).
  ENDMETHOD.

ENDCLASS.
