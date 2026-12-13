CLASS zcl_turkiye_text DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    "! Upper case by Turkish rules: i becomes İ and ı becomes I.
    "! to_upper( ) and TRANSLATE ... TO UPPER CASE follow the logon
    "! language, so the same program turns "izmir" into "IZMIR" for a user
    "! logged on in English. This method gives "İZMİR" for every user.
    CLASS-METHODS upper
      IMPORTING
        text          TYPE csequence
      RETURNING
        VALUE(result) TYPE string.

    "! Lower case by Turkish rules: İ becomes i and I becomes ı.
    CLASS-METHODS lower
      IMPORTING
        text          TYPE csequence
      RETURNING
        VALUE(result) TYPE string.

ENDCLASS.


CLASS zcl_turkiye_text IMPLEMENTATION.

  METHOD upper.
    " The Turkish letters are replaced first, each by the letter at the
    " same place in the second list. What is left for to_upper( ) is the
    " same in every language.
    result = translate( val  = text
                        from = `iışğüöç`
                        to   = `İIŞĞÜÖÇ` ).
    result = to_upper( result ).
  ENDMETHOD.

  METHOD lower.
    result = translate( val  = text
                        from = `İIŞĞÜÖÇ`
                        to   = `iışğüöç` ).
    result = to_lower( result ).
  ENDMETHOD.

ENDCLASS.
