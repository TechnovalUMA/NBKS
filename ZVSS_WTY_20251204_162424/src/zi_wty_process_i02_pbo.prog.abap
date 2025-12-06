*&---------------------------------------------------------------------*
*& Include ZI_WTY_PROCESS_I02_PBO
*&---------------------------------------------------------------------*

MODULE claims_active_tab_set OUTPUT.

  claims-activetab = g_claims-pressed_tab.
  CASE g_claims-pressed_tab.
    WHEN c_claims-tab1.
      g_claims-subscreen = '9001'.
    WHEN c_claims-tab2.
      g_claims-subscreen = '9002'.
    WHEN c_claims-tab3.
      g_claims-subscreen = '9003'.
    WHEN c_claims-tab4.
      g_claims-subscreen = '9004'.
    WHEN c_claims-tab5.
      g_claims-subscreen = '9005'.
    WHEN c_claims-tab6.
      g_claims-subscreen = '9006'.
    WHEN c_claims-tab7.
      g_claims-subscreen = '9007'.
    WHEN c_claims-tab8.
      g_claims-subscreen = '9008'.
    WHEN OTHERS.
  ENDCASE.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module STATUS_9000 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE status_9000 OUTPUT.

* SET PF-STATUS 'xxxxxxxx'.
  SET TITLEBAR 'ZWTY_CLAIMS'.

* Prepare objects
  IF gv_init = abap_false.
    lo_app->m_init_objects( ).
    gv_init = abap_true.
  ENDIF.

ENDMODULE.
