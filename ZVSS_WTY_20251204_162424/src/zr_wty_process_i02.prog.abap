*&---------------------------------------------------------------------*
*& Report ZR_WTY_PROCESS_I02
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zr_wty_process_i02 MESSAGE-ID zwty_msg.

INCLUDE zi_wty_process_i02_top.
INCLUDE zi_wty_process_i02_sel.

INCLUDE zi_wty_process_i02_pbo.
INCLUDE zr_wty_process_i02_pai.
INCLUDE zi_wty_process_i02_f01.

INITIALIZATION.
  CREATE OBJECT : lo_obj,
                  lo_app.

AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_file.

  CHECK lo_app IS BOUND.
  lo_app->m_f4_file( ).


AT SELECTION-SCREEN.

  CHECK lo_app IS BOUND.
*  lo_app->m_scr_validations( ).

START-OF-SELECTION.

  CHECK lo_app IS BOUND.
  CHECK lo_obj IS BOUND.

  CASE abap_true.
    WHEN rb_upl.
      lo_app->m_upload_file( ).

      lo_obj->m_process_file( iv_file = p_file
                              it_tab = gt_tab ).

    WHEN rb_prc.
      lo_app->m_get_data( ).
      CALL SCREEN 9000.
    WHEN OTHERS.
  ENDCASE.

END-OF-SELECTION.
  CHECK lo_obj IS BOUND.
