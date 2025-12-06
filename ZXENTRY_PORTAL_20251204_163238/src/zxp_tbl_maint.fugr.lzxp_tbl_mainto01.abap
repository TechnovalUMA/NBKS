*----------------------------------------------------------------------*
***INCLUDE LZXP_TBL_MAINTO01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module PASSWORD OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE PASSWORD OUTPUT.
  IF ZXP_LOGIN IS NOT INITIAL.
    LOOP AT SCREEN.
      IF SCREEN-NAME = 'ZXP_LOGIN-CLIENT_SECRET'.
        SCREEN-INVISIBLE = '1'.
        MODIFY SCREEN.
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDMODULE.
*&---------------------------------------------------------------------*
*& Module HIDE_IV OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE HIDE_IV OUTPUT.

  FIELD-SYMBOLS: <COLS> LIKE LINE OF TCTRL_ZXP_LOGIN-COLS.

  LOOP AT TCTRL_ZXP_LOGIN-COLS ASSIGNING <COLS>.
    CASE <COLS>-SCREEN-NAME.
      WHEN 'ZXP_LOGIN-IV'   OR
           '*ZXP_LOGIN-IV'.
*      IF SY-UCOMM = 'SHOW' .
        <COLS>-INVISIBLE = 'X'.
        <COLS>-INVISIBLE = '1'.
*      ELSE.
*        ‹COLS>-INVISIBLE = ' '.
*      ENDIF.
  ENDCASE.

ENDLOOP.

*    LOOP AT SCREEN.
*      IF SCREEN-NAME = 'ZXP_LOGIN-IV' OR
*         SCREEN-NAME = '*ZXP_LOGIN-IV'.
*        SCREEN-VISIBLE = 0.
**        SCREEN-INVISIBLE = 1.
**        SCREEN-ACTIVE    = 0.
*        MODIFY SCREEN.
*      ENDIF.
*    ENDLOOP.
ENDMODULE.
