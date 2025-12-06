FUNCTION ZXJS_FILL_ORDER_UI.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER
*"     REFERENCE(IO_ORDER_UI) TYPE REF TO  /DBE/CL_ORDER_UI
*"----------------------------------------------------------------------
  GO_ORDER    = IO_ORDER.
  GO_ORDER_UI = IO_ORDER_UI.
  LO_XJS_JOB  = ZCL_XJS_JOB=>GET_INSTANCE( ).

  MO_SRS = NEW #( GO_ORDER ).

  IF LINE_EXISTS( GO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ] ).
    MO_SRS ?= GO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ]-OBJREF.
  ENDIF.

  PERFORM EXTRACT_LTEXT.

ENDFUNCTION.
