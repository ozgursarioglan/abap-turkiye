CLASS zcl_turkiye_in_words DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    "! Writes a whole number in Turkish words: 1234 becomes
    "! "bin iki yüz otuz dört", or "BinİkiYüzOtuzDört" if joined.
    "! Digits after the decimal point are dropped.
    CLASS-METHODS number
      IMPORTING
        value         TYPE numeric
        joined        TYPE abap_bool DEFAULT abap_false
      RETURNING
        VALUE(result) TYPE string.

    "! Writes an amount in Turkish words, as on an invoice or a cheque:
    "! 1234.56 becomes "bin iki yüz otuz dört Türk lirası elli altı kuruş",
    "! or "BinİkiYüzOtuzDörtTL ElliAltıKr" if joined. The amount is rounded
    "! to two decimal places. Pass unit and subunit for another currency.
    CLASS-METHODS amount
      IMPORTING
        value         TYPE numeric
        joined        TYPE abap_bool DEFAULT abap_false
        unit          TYPE csequence OPTIONAL
        subunit       TYPE csequence OPTIONAL
      RETURNING
        VALUE(result) TYPE string.

  PRIVATE SECTION.
    TYPES ty_whole TYPE p LENGTH 16 DECIMALS 0.
    TYPES ty_words TYPE STANDARD TABLE OF string WITH DEFAULT KEY.
    TYPES: BEGIN OF ty_vocabulary,
             ones    TYPE ty_words,
             tens    TYPE ty_words,
             scales  TYPE ty_words,
             hundred TYPE string,
             zero    TYPE string,
             minus   TYPE string,
             unit    TYPE string,
             subunit TYPE string,
           END OF ty_vocabulary.

    CLASS-METHODS vocabulary
      IMPORTING
        joined        TYPE abap_bool
      RETURNING
        VALUE(result) TYPE ty_vocabulary.

    CLASS-METHODS whole_in_words
      IMPORTING
        value         TYPE ty_whole
        words         TYPE ty_vocabulary
        joined        TYPE abap_bool
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS group_in_words
      IMPORTING
        value         TYPE i
        words         TYPE ty_vocabulary
        joined        TYPE abap_bool
      RETURNING
        VALUE(result) TYPE string.

    CLASS-METHODS add_word
      IMPORTING
        word   TYPE string
        joined TYPE abap_bool
      CHANGING
        text   TYPE string.

ENDCLASS.


CLASS zcl_turkiye_in_words IMPLEMENTATION.

  METHOD number.
    DATA: whole TYPE ty_whole,
          words TYPE ty_vocabulary,
          text  TYPE string.

    whole = trunc( abs( value ) ).
    words = vocabulary( joined ).
    result = whole_in_words( value  = whole
                             words  = words
                             joined = joined ).
    IF value < 0 AND whole > 0.
      text = words-minus.
      add_word( EXPORTING word   = result
                          joined = joined
                CHANGING  text   = text ).
      result = text.
    ENDIF.
  ENDMETHOD.

  METHOD amount.
    DATA: rounded TYPE p LENGTH 16 DECIMALS 2,
          whole   TYPE ty_whole,
          cents   TYPE i,
          words   TYPE ty_vocabulary,
          part    TYPE string.

    " The assignment rounds to two decimal places.
    rounded = abs( value ).
    whole = trunc( rounded ).
    cents = frac( rounded ) * 100.

    words = vocabulary( joined ).
    IF unit IS SUPPLIED.
      words-unit = unit.
    ENDIF.
    IF subunit IS SUPPLIED.
      words-subunit = subunit.
    ENDIF.

    IF whole > 0 OR cents = 0.
      result = whole_in_words( value  = whole
                               words  = words
                               joined = joined ).
      add_word( EXPORTING word   = words-unit
                          joined = joined
                CHANGING  text   = result ).
    ENDIF.

    IF cents > 0.
      whole = cents.
      part = whole_in_words( value  = whole
                             words  = words
                             joined = joined ).
      add_word( EXPORTING word   = words-subunit
                          joined = joined
                CHANGING  text   = part ).
      IF result IS INITIAL.
        result = part.
      ELSE.
        CONCATENATE result part INTO result SEPARATED BY space.
      ENDIF.
    ENDIF.

    IF value < 0 AND rounded > 0.
      part = words-minus.
      add_word( EXPORTING word   = result
                          joined = joined
                CHANGING  text   = part ).
      result = part.
    ENDIF.
  ENDMETHOD.

  METHOD vocabulary.
    " Two word lists and no case conversion at run time: to_upper( )
    " follows the logon language, so "iki" would become "Iki" for a user
    " who is logged on in English.
    IF joined = abap_true.
      SPLIT `Bir İki Üç Dört Beş Altı Yedi Sekiz Dokuz` AT space INTO TABLE result-ones.
      SPLIT `On Yirmi Otuz Kırk Elli Altmış Yetmiş Seksen Doksan` AT space INTO TABLE result-tens.
      SPLIT `Bin Milyon Milyar Trilyon Katrilyon Kentilyon Sekstilyon Septilyon Oktilyon`
        AT space INTO TABLE result-scales.
      result-hundred = `Yüz`.
      result-zero = `Sıfır`.
      result-minus = `Eksi`.
      result-unit = `TL`.
      result-subunit = `Kr`.
    ELSE.
      SPLIT `bir iki üç dört beş altı yedi sekiz dokuz` AT space INTO TABLE result-ones.
      SPLIT `on yirmi otuz kırk elli altmış yetmiş seksen doksan` AT space INTO TABLE result-tens.
      SPLIT `bin milyon milyar trilyon katrilyon kentilyon sekstilyon septilyon oktilyon`
        AT space INTO TABLE result-scales.
      result-hundred = `yüz`.
      result-zero = `sıfır`.
      result-minus = `eksi`.
      result-unit = `Türk lirası`.
      result-subunit = `kuruş`.
    ENDIF.
  ENDMETHOD.

  METHOD whole_in_words.
    DATA: rest   TYPE ty_whole,
          groups TYPE STANDARD TABLE OF i WITH DEFAULT KEY,
          group  TYPE i,
          level  TYPE i,
          scale  TYPE i,
          word   TYPE string.

    IF value = 0.
      result = words-zero.
      RETURN.
    ENDIF.

    " Groups of three digits, the lowest one first.
    rest = value.
    WHILE rest > 0.
      group = rest MOD 1000.
      APPEND group TO groups.
      rest = rest DIV 1000.
    ENDWHILE.

    level = lines( groups ).
    WHILE level > 0.
      READ TABLE groups INDEX level INTO group.
      scale = level - 1.
      IF group > 0.
        " One thousand is "bin", not "bir bin".
        IF NOT ( scale = 1 AND group = 1 ).
          word = group_in_words( value  = group
                                 words  = words
                                 joined = joined ).
          add_word( EXPORTING word   = word
                              joined = joined
                    CHANGING  text   = result ).
        ENDIF.
        IF scale > 0.
          READ TABLE words-scales INDEX scale INTO word.
          add_word( EXPORTING word   = word
                              joined = joined
                    CHANGING  text   = result ).
        ENDIF.
      ENDIF.
      level = level - 1.
    ENDWHILE.
  ENDMETHOD.

  METHOD group_in_words.
    DATA: hundreds TYPE i,
          tens     TYPE i,
          ones     TYPE i,
          word     TYPE string.

    hundreds = value DIV 100.
    tens = ( value MOD 100 ) DIV 10.
    ones = value MOD 10.

    " One hundred is "yüz", not "bir yüz".
    IF hundreds > 1.
      READ TABLE words-ones INDEX hundreds INTO word.
      add_word( EXPORTING word   = word
                          joined = joined
                CHANGING  text   = result ).
    ENDIF.
    IF hundreds > 0.
      add_word( EXPORTING word   = words-hundred
                          joined = joined
                CHANGING  text   = result ).
    ENDIF.
    IF tens > 0.
      READ TABLE words-tens INDEX tens INTO word.
      add_word( EXPORTING word   = word
                          joined = joined
                CHANGING  text   = result ).
    ENDIF.
    IF ones > 0.
      READ TABLE words-ones INDEX ones INTO word.
      add_word( EXPORTING word   = word
                          joined = joined
                CHANGING  text   = result ).
    ENDIF.
  ENDMETHOD.

  METHOD add_word.
    IF text IS INITIAL.
      text = word.
    ELSEIF joined = abap_true.
      CONCATENATE text word INTO text.
    ELSE.
      CONCATENATE text word INTO text SEPARATED BY space.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
