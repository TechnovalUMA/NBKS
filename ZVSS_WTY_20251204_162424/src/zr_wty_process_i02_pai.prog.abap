*&---------------------------------------------------------------------*
*& Include ZR_WTY_PROCESS_I02_PAI
*&---------------------------------------------------------------------*

MODULE claims_active_tab_get INPUT.

  ok_code = sy-ucomm.
  CASE ok_code.
    WHEN c_claims-tab1.
      g_claims-pressed_tab = c_claims-tab1.
    WHEN c_claims-tab2.
      g_claims-pressed_tab = c_claims-tab2.
    WHEN c_claims-tab3.
      g_claims-pressed_tab = c_claims-tab3.
    WHEN c_claims-tab4.
      g_claims-pressed_tab = c_claims-tab4.
    WHEN c_claims-tab5.
      g_claims-pressed_tab = c_claims-tab5.
    WHEN c_claims-tab6.
      g_claims-pressed_tab = c_claims-tab6.
    WHEN c_claims-tab7.
      g_claims-pressed_tab = c_claims-tab7.
    WHEN c_claims-tab8.
      g_claims-pressed_tab = c_claims-tab8.
    WHEN OTHERS.
  ENDCASE.

ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9000  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_9000 INPUT.
  CASE sy-ucomm.
    WHEN 'BACK'.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9002  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE user_command_9002 INPUT.

ENDMODULE.
