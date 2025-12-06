class ZCL_XJS_ORDER_SEARCH_RESULT definition
  public
  final
  create public .

public section.
  type-pools ZXJST .

  interfaces IF_BADI_INTERFACE .
  interfaces /DBE/IF_EX_ORD_SEARCH_RESULT .
protected section.
private section.
ENDCLASS.



CLASS ZCL_XJS_ORDER_SEARCH_RESULT IMPLEMENTATION.


  METHOD /DBE/IF_EX_ORD_SEARCH_RESULT~CHANGE_ORD_SEARCH_RESULT.

    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
