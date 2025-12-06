*&---------------------------------------------------------------------*
*& Include          ZI_WTY_PROCESS_I01_SEL
*&---------------------------------------------------------------------*


SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE TEXT-t01.

  SELECT-OPTIONS :
    s_order for lv_order MEMORY ID ORDER,
    s_jobno FOR lv_jobnr MEMORY ID JOBNO,
    s_clmty FOR lv_clmty NO INTERVALS NO-EXTENSION,
    s_clmno FOR lv_clmno NO INTERVALS NO-EXTENSION ,
    s_astate FOR lv_astate NO INTERVALS NO-EXTENSION,
    s_clmdt FOR lv_clmdt NO-EXTENSION.

SELECTION-SCREEN END OF BLOCK b1.
