FUNCTION ZXJS_DISPLAY_LOG.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER
*"  TABLES
*"      I_PARAMS STRUCTURE  SPAR
*"----------------------------------------------------------------------
  IF IO_ORDER IS BOUND.
    GO_ORDER   = IO_ORDER.
  ENDIF.



ENDFUNCTION.
