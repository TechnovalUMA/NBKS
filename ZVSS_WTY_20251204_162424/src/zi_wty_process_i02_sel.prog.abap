*&---------------------------------------------------------------------*
*& Include          ZI_WTY_PROCESS_I02_SEL
*&---------------------------------------------------------------------*

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME.

  PARAMETERS :
    rb_upl RADIOBUTTON GROUP g1.
  SELECTION-SCREEN BEGIN OF BLOCK b2 WITH FRAME.
    PARAMETERS :
      p_file TYPE string.
  SELECTION-SCREEN END OF BLOCK b2.

  PARAMETERS :
  rb_prc RADIOBUTTON GROUP g1 DEFAULT 'X'.

  SELECTION-SCREEN BEGIN OF BLOCK b3 WITH FRAME.
    SELECT-OPTIONS :
      s_file FOR gv_filename NO INTERVALS DEFAULT 'TEST_2206_2.I02',
      s_order FOR gv_order,
      s_crtdt FOR sy-datum,
      s_crttm FOR sy-uzeit,
      s_status FOR gv_status.
  SELECTION-SCREEN END OF BLOCK b3.

SELECTION-SCREEN END OF BLOCK b1.
