FUNCTION ZXHPJS_FILL_ORDER_UI.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER
*"     REFERENCE(IO_ORDER_UI) TYPE REF TO  /DBE/CL_ORDER_UI
*"----------------------------------------------------------------------
  GO_ORDER     = IO_ORDER.
  GO_ORDER_UI  = IO_ORDER_UI.

  PERFORM EXTRACT_LTEXT.

ENDFUNCTION.
