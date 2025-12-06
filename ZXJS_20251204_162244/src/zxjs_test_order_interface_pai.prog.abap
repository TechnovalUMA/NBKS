*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_2000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE USER_COMMAND_2000 INPUT.
  CASE OK_CODE.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL' OR 'EXIT'.
      PERFORM FREE_OBJECTS.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND_2100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE EXIT_COMMAND_2100 INPUT.
  CASE OK_CODE.
    WHEN 'ENTER'.
*      IF LINES ARE MODIFIED THEN AT SAVE LATER ON SCREEN 3000
      IF LINE_EXISTS( LT_ALV_2100[ MODIFIED = 'X' ] ).
*        DATA(XJS_IDENTIFIER) = LT_ALV_2100[ MODIFIED = 'X' ]-XJS_IDENTIFIER.
*        ASSIGN LT_ALV_2100[ XJS_IDENTIFIER = XJS_IDENTIFIER ] TO <LS_ALV_2100>.
        <LS_ALV_2100>-MODIFIED = 'X'.
      ENDIF.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
