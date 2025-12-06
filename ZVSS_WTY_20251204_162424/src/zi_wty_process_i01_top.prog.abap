*&---------------------------------------------------------------------*
*& Include          ZI_WTY_PROCESS_I01_TOP
*&---------------------------------------------------------------------*

DATA :
  lv_clmty  TYPE wty_clmty,
  lv_order  TYPE /dbe/vbeln_va,
  lv_jobnr  TYPE /dbe/jobnr,
  lv_clmno  TYPE wty_clmno,
  lv_astate	TYPE wty_astate,
  lv_clmdt  TYPE /dbe/wtydate.

DATA :
  lo_obj TYPE REF TO zcl_wty_process_i01.
