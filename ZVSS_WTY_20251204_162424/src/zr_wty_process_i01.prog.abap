*&---------------------------------------------------------------------*
*& Report ZR_WTY_PROCESS_I01
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zr_wty_process_i01.

INCLUDE zi_wty_process_i01_top.
INCLUDE zi_wty_process_i01_sel.

INITIALIZATION.
  CREATE OBJECT lo_obj.

START-OF-SELECTION.
  CHECK lo_obj IS BOUND.

  lo_obj->m_process( is_inputs = VALUE #( order = s_order[]
                                          jobnr = s_jobno[]
                                          clmty = s_clmty[]
                                          clmno = s_clmno[]
                                          astate = s_astate[]
                                          clmdt = s_clmdt[]
                                         )
                   ).

END-OF-SELECTION.
  CHECK lo_obj IS BOUND.
