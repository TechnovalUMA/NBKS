*----------------------------------------------------------------------*
***INCLUDE LZXP_TBL_MAINTF01.
*----------------------------------------------------------------------*
FORM GENERATE_IV_ENCRYPT_SECRET.

*  "Definition of a type to check the content of the table
  TYPES: BEGIN OF LTY_TOTAL.
           INCLUDE STRUCTURE ZXP_LOGIN.
           INCLUDE STRUCTURE VIMTBFLAGS.
  TYPES: END OF LTY_TOTAL.
*
  FIELD-SYMBOLS: <LS_TOTAL> TYPE LTY_TOTAL.

  DATA: F_INDEX                 LIKE SY-TABIX, "Index to note the lines found"

        I_KEY                   TYPE  XSTRING,
        I_KEY_PEM               TYPE  XSTRING,
        I_DATA_XSTR             TYPE  XSTRING,
        I_INITIALIZATION_VECTOR TYPE  XSTRING,
        I_PADDING_STANDARD      TYPE  ZCL_BYTE_PADDING_UTILITY=>MTY_PADDING_STANDARD,
        I_ENCRYPTION_MODE       TYPE  ZCL_AES_UTILITY=>MTY_ENCRYPTION_MODE,
        E_DATA_ENCRYPT          TYPE  XSTRING,
        E_DATA_DECRYPT          TYPE  XSTRING.

  LOOP AT TOTAL ASSIGNING <LS_TOTAL> CASTING.
    CASE <ACTION>.
      WHEN 'N'.
        READ TABLE EXTRACT WITH KEY <VIM_XTOTAL_KEY>.
        IF SY-SUBRC EQ 0.
          F_INDEX = SY-TABIX.
        ELSE.
          CLEAR F_INDEX.
        ENDIF.
        "(MAKE DESIRED CHANGES TO THE LINE TOTAL)

        I_KEY                   = '603DEB1015CA71BE2B73AEF0857D77811F352C073B6108D72D9810A30914DFF4'.
        I_INITIALIZATION_VECTOR = '000102030405060708090A0B0C0D0E0F'.
        I_ENCRYPTION_MODE       = ZCL_AES_UTILITY=>MC_ENCRYPTION_MODE_CBC.

        ZCL_AES_UTILITY=>ENCRYPT_XSTRING(
          EXPORTING
            I_KEY                   = I_KEY
            I_DATA                  = XCO_CP=>STRING( <LS_TOTAL>-CLIENT_SECRET )->AS_XSTRING( XCO_CP_CHARACTER=>CODE_PAGE->UTF_8 )->VALUE
            I_INITIALIZATION_VECTOR = I_INITIALIZATION_VECTOR
            I_ENCRYPTION_MODE       = I_ENCRYPTION_MODE
          IMPORTING
            E_DATA                  = E_DATA_ENCRYPT ).

        ZCL_AES_UTILITY=>DECRYPT_XSTRING(
          EXPORTING
            I_KEY                   = I_KEY
            I_DATA                  = E_DATA_ENCRYPT
            I_INITIALIZATION_VECTOR = I_INITIALIZATION_VECTOR
            I_ENCRYPTION_MODE       = I_ENCRYPTION_MODE
          IMPORTING
            E_DATA                  = E_DATA_DECRYPT ).

        DATA(E_DATA_DECRYPT_STR) = CL_BCS_CONVERT=>XSTRING_TO_STRING( IV_XSTR = E_DATA_DECRYPT
                                                                      IV_CP   = 4110                 " SAP character set identification
                                                                      ).

        CL_ABAP_UNIT_ASSERT=>ASSERT_EQUALS( ACT = <LS_TOTAL>-CLIENT_SECRET EXP = E_DATA_DECRYPT_STR ).
        <LS_TOTAL>-CLIENT_SECRET = CL_WEB_HTTP_UTILITY=>ENCODE_X_BASE64( UNENCODED = E_DATA_ENCRYPT ).

        CHECK F_INDEX GT 0.
        EXTRACT = TOTAL.
        MODIFY EXTRACT INDEX F_INDEX.

      WHEN 'U'.
      WHEN 'D'.
      WHEN OTHERS.
    ENDCASE.
  ENDLOOP.


ENDFORM.
