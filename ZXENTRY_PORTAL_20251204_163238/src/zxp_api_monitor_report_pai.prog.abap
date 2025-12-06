*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND_2000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_2000 INPUT.
*  DATA:
*    LV_UCOMM LIKE SY-UCOMM.
*  LV_UCOMM = SY-UCOMM.
  CASE OK_CODE.
    WHEN '&NTE'.
      PERFORM GET_DATA.

      CALL METHOD O_GRID->REFRESH_TABLE_DISPLAY
        EXPORTING
          IS_STABLE = VALUE #( COL = 'X' ROW = 'X' )   " With Stable Rows/Columns
        EXCEPTIONS
          FINISHED  = 1
          OTHERS    = 2.
      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                   WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL' OR 'EXIT'.
      PERFORM FREE_OBJECTS.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
