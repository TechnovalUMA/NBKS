class ZCL_XJS_BADI_ORDER_UI_GBOX definition
  public
  final
  create public .

public section.
  type-pools ZXJST .

  interfaces IF_BADI_INTERFACE .
  interfaces /DBE/IF_EX_ORDER_UI_GBOX .
protected section.
private section.
ENDCLASS.



CLASS ZCL_XJS_BADI_ORDER_UI_GBOX IMPLEMENTATION.


  METHOD /DBE/IF_EX_ORDER_UI_GBOX~BEFORE_SCREEN_DETERMINATION.
* ----------------------------------------------------------------------------------- *
* This method can be used to modify screen determination structure.
* ----------------------------------------------------------------------------------- *
* Please skip following steps when screen determination base
* on split header type is not requested.
* ----------------------------------------------------------------------------------- *
* When this implementation is active then for field H_AUFART is used header (split 1) order type.
* For field AUFART is used split order type.
* If no split header is selected then header order type is used.
* Please follow also next steps:
*     create new Criteria table for subscreen determination based on criteria table /DBM/ORD_SCREEN2 where field H_AUFART is used instead of field AUFART
*     copy content of criteria table /DBM/ORD_SCREEN2 to new criteria table with field H_AUFART.
*     add new criteria table to subscreen determination access sequence instead of criteria table /DBM/ORD_SCREEN2
* If above metioned steps are missing then Order Header screen can be determined based on selected split header.

*  EXAMPLE OF IMPLEMENTATION:
*    IF IS_SPLHDR_COM-AUFART IS NOT INITIAL.
*      MOVE-CORRESPONDING IS_SPLHDR_COM TO CS_ORDER_SCREENS_DET_COM.
*    ENDIF.
* ----------------------------------------------------------------------------------- *
* ----------------------------------------------------------------------------------- *
*  IF SY-UNAME = 'AHMED.NASR'.
*    BREAK-POINT.
*  ENDIF.
* ----------------------------------------------------------------------------------- *
ENDMETHOD.


  METHOD /DBE/IF_EX_ORDER_UI_GBOX~GET_SCREEN_INFO.

    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.

  ENDMETHOD.


  METHOD /DBE/IF_EX_ORDER_UI_GBOX~SET_ORDER_SUBSCREEN_DATA.
* ------------------------------------------------------------------------------- *
*--> Initialize the ms_dialog_control-ok_code in the order instance. In
*    the PAI of this group box subscreen the possibly changed value
*    will be written back.
*    Remark: This explicit data transfer is only need when the
*    PAI-coding of the external subscreen has set the ok_code manually.
*    Buttons on external subscreens set the ok_code automatically.
* ------------------------------------------------------------------------------- *
    IF IV_CURR_REPID = 'SAPLZXP_ORDER_UI'.
*    IF IV_CURR_REPID = 'SAPLZXJS_ORDER_UI'.

      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.

*   Provide the global order class to function group ZXJS_ORDER_UI
      CALL FUNCTION 'ZXP_FILL_ORDER_UI'
        EXPORTING
          IO_ORDER    = IO_ORDER
          IO_ORDER_UI = IO_ORDER_UI.
    ENDIF.
* ------------------------------------------------------------------------------- *
  ENDMETHOD.
ENDCLASS.
