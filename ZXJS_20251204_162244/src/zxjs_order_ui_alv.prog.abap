*&---------------------------------------------------------------------*
*&       Class LCL_EVENT_HANDLER
*&---------------------------------------------------------------------*
*        Text
*----------------------------------------------------------------------*
CLASS LCL_EVENT_HANDLER DEFINITION FINAL.

  PUBLIC SECTION.
    METHODS:
*--Adding actions on toolbar
      HANDLE_TOOLBAR
        FOR EVENT TOOLBAR OF CL_GUI_ALV_GRID
        IMPORTING E_OBJECT E_INTERACTIVE,

*--Controlling actions on toolbar
      HANDLE_USER_COMMAND
        FOR EVENT USER_COMMAND OF CL_GUI_ALV_GRID
        IMPORTING E_UCOMM,

*--Controlling data changes when ALV Grid is editable
      HANDLE_DATA_CHANGED
        FOR EVENT DATA_CHANGED OF CL_GUI_ALV_GRID
        IMPORTING ER_DATA_CHANGED E_ONF4 E_ONF4_BEFORE E_ONF4_AFTER E_UCOMM,

*--To be triggered after data changing is finished
      HANDLE_DATA_CHANGED_FINISHED
        FOR EVENT DATA_CHANGED_FINISHED OF CL_GUI_ALV_GRID
        IMPORTING E_MODIFIED ET_GOOD_CELLS,

*--To be triggered after clicking a button on a row cell
      HANDLE_BUTTON_CLICK
        FOR EVENT BUTTON_CLICK OF CL_GUI_ALV_GRID
        IMPORTING ES_COL_ID ES_ROW_NO,

*--To be triggered after clicking a button on a row cell
      HANDLE_DOUBLE_CLICK
        FOR EVENT DOUBLE_CLICK OF CL_GUI_ALV_GRID
        IMPORTING E_ROW	E_COLUMN ES_ROW_NO,

*--To be triggered after equipment hotspot is clicked
      HANDLE_HOTSPOT_CLICK
        FOR EVENT HOTSPOT_CLICK OF CL_GUI_ALV_GRID
        IMPORTING E_ROW_ID
                  E_COLUMN_ID
                  ES_ROW_NO,

*--To be triggered after F4 VALUE HELP
      HANDLE_F4_HELP
        FOR EVENT ONF4 OF CL_GUI_ALV_GRID
        IMPORTING E_FIELDNAME
                  E_FIELDVALUE
                  ES_ROW_NO
                  ER_EVENT_DATA
                  ET_BAD_CELLS
                  E_DISPLAY,

*--To be triggered after F4 VALUE HELP
      HANDLE_AFTER_REFRESH
        FOR EVENT AFTER_REFRESH OF CL_GUI_ALV_GRID.

  PRIVATE SECTION.
ENDCLASS.                    "lcl_handle_events DEFINITION

*&---------------------------------------------------------------------*
*&       Class (Implementation)  LCL_EVENT_HANDLER
*&---------------------------------------------------------------------*
*        Text
*----------------------------------------------------------------------*
CLASS LCL_EVENT_HANDLER IMPLEMENTATION.
*--Handle Toolbar
  METHOD HANDLE_TOOLBAR .
*    PERFORM HANDLE_TOOLBAR USING E_OBJECT E_INTERACTIVE .

*   In event handler method for event TOOLBAR: Append own functions
*   by using event parameter E_OBJECT.
*  ....................................................................
*   E_OBJECT of event TOOLBAR is of type REF TO CL_ALV_EVENT_TOOLBAR_SET.
*   This class has got one attribute, namly MT_TOOLBAR, which
*  * is a table of type TTB_BUTTON. One line of this table is
*   defined by the Structure STB_BUTTON (see data deklaration above).
*
*   A remark to the flag E_INTERACTIVE:
*   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*           'e_interactive' is set, if this event is raised due to
*           the call of 'set_toolbar_interactive' by the user.
*           You can distinguish this way if the event was raised
*           by yourself or by ALV
*           (e.g. in method 'refresh_table_display').
*           An application of this feature is still unknown... :-)

*     Append a separator to normal toolbar
*    APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
**   Append an icon to show normal toolbar
**    APPEND VALUE #( FUNCTION  = CL_GUI_ALV_GRID=>MC_FC_REFRESH
**                    ICON      = ICON_REFRESH
**                    QUICKINFO = 'Refresh Log'
**                    TEXT      = 'Refresh'
**                    DISABLED  = ABAP_FALSE
**                    ) TO E_OBJECT->MT_TOOLBAR.
**
***   Append a separator to normal toolbar
**      APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
**      APPEND VALUE #( FUNCTION  = 'GET_ALL_XJS_JOBS'
**                      ICON      = ICON_VIEW_TABLE
**                      QUICKINFO = 'Display XJS Jobs'
**                      TEXT      = 'Display XJS Jobs'
**                      DISABLED  = ABAP_FALSE ) TO E_OBJECT->MT_TOOLBAR.

  ENDMETHOD.
*--Handle User Command
  METHOD HANDLE_USER_COMMAND .
*    PERFORM HANDLE_USER_COMMAND USING E_UCOMM  .

*    DATA: SELTAB       TYPE TABLE OF RSPARAMS.
*    CASE SY-DYNNR.
*      WHEN '2100'.
*        REFRESH: SELTAB.
*        CASE E_UCOMM.
*          WHEN 'TOGGLE_HTML_LOG'.
**            IF APILOG = ABAP_TRUE.
**              APILOG = ABAP_FALSE.
**              MESSAGE 'Display Response in HTML Log Off' TYPE 'S'.
**            ELSE.
**              APILOG = ABAP_TRUE.
**              MESSAGE 'Display Response in HTML Log On' TYPE 'S'.
**            ENDIF.
*          WHEN 'API_MONITOR'.
*            SELTAB = VALUE #(
*                             ( SELNAME = 'BUKRS'  KIND = 'P' SIGN = 'I' OPTION = 'EQ'  LOW = S_SYSTEM_MAP-BUKRS  HIGH = '' )
*                             ( SELNAME = 'SERVER' KIND = 'P' SIGN = 'I' OPTION = 'EQ'  LOW = S_SYSTEM_MAP-SERVER HIGH = '' )
*                            ).
*
*            SUBMIT ZXJS_API_MONITOR_REPORT WITH SELECTION-TABLE SELTAB AND RETURN.
*          WHEN 'GET_ALL_XJS_JOBS'.
**          IF SY-UNAME = 'AHMED.NASR'.
**            BREAK-POINT.
**          ENDIF.
*
*            OK_CODE = 'GET_ALL_XJS_JOBS'.
*            PERFORM LIST_XENTRY_JOBS.
*          WHEN OTHERS.
*        ENDCASE.
*      WHEN OTHERS.
*    ENDCASE.

  ENDMETHOD.
*--Handle Data Changed
  METHOD HANDLE_DATA_CHANGED .
*    PERFORM HANDLE_DATA_CHANGED USING ER_DATA_CHANGED  E_ONF4 E_ONF4_BEFORE E_ONF4_AFTER E_UCOMM.

*&---------------------------------------------------------------------*
    DATA: LS_MOD_CELL TYPE LVC_S_MODI,
          LV_VALUE    TYPE LVC_VALUE,
          LV_DEC_VAL  TYPE P LENGTH 16 DECIMALS 2 VALUE 0.
*&---------------------------------------------------------------------*
    SORT ER_DATA_CHANGED->MT_MOD_CELLS BY ROW_ID.
*&---------------------------------------------------------------------*
*    LOOP AT ER_DATA_CHANGED->MT_MOD_CELLS INTO LS_MOD_CELL.
*      CASE LS_MOD_CELL-FIELDNAME.
**      WHEN 'FIELDNAME' OR
**           'FIELDNAME1'.
**        LV_DEC_VAL = LS_MOD_CELL-VALUE.
**        ER_DATA_CHANGED->MODIFY_CELL(
**          EXPORTING
**            I_ROW_ID    = LS_MOD_CELL-ROW_ID
**            I_FIELDNAME = LS_MOD_CELL-FIELDNAME
**            I_VALUE     = LV_DEC_VAL ).
*        WHEN OTHERS.
*          ER_DATA_CHANGED->MODIFY_CELL(
*            EXPORTING
*              I_ROW_ID    = LS_MOD_CELL-ROW_ID
*              I_FIELDNAME = LS_MOD_CELL-FIELDNAME
*              I_VALUE     = LS_MOD_CELL-VALUE ).
*      ENDCASE.
*     ENDLOOP.
  ENDMETHOD.
*--Handle Data Changed Finished
  METHOD HANDLE_DATA_CHANGED_FINISHED .
*    PERFORM HANDLE_DATA_CHANGED_FINISHED USING E_MODIFIED ET_GOOD_CELLS .
  ENDMETHOD .
*--Handle Button Click
  METHOD HANDLE_BUTTON_CLICK.
*    PERFORM HANDLE_BUTTON_CLICK USING ES_COL_ID ES_ROW_NO.

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

*    IF LINE_EXISTS( LT_ALV_2100[ ES_ROW_NO-ROW_ID ] ).
*      LS_ALV_2100 = LT_ALV_2100[ ES_ROW_NO-ROW_ID ].
**      PERFORM READ_XENTRY_JOB_BY_ID USING IDENTIFIER.
*    ENDIF.

  ENDMETHOD .
*--Handle Double Click
  METHOD HANDLE_DOUBLE_CLICK.
*    PERFORM HANDLE_DOUBLE_CLICK USING E_ROW  E_COLUMN ES_ROW_NO.

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

**      The event DOUBLE_CLICK provides parameters for row and column
**      of the click. Use row parameter to select a line of the
**      corresponding internal table.
**      read selected row from internal table
*    IF LINE_EXISTS( LT_ALV_2100[ E_ROW-INDEX ] ).
*      LS_ALV_2100 = LT_ALV_2100[ ES_ROW_NO-ROW_ID ].
**      PERFORM READ_XENTRY_JOB_BY_ID USING IDENTIFIER.
*    ENDIF.

  ENDMETHOD .
*--Handle Hotspot Click
  METHOD HANDLE_HOTSPOT_CLICK.
*    PERFORM HANDLE_HOTSPOT_CLICK USING E_ROW_ID E_COLUMN_ID ES_ROW_NO.
  ENDMETHOD .
*--Handle F4 VALUE HELP
  METHOD HANDLE_F4_HELP .
*    PERFORM HANDLE_F4_VALUEHELP USING E_FIELDNAME E_FIELDVALUE ES_ROW_NO ER_EVENT_DATA ET_BAD_CELLS E_DISPLAY.
*    ER_EVENT_DATA->M_EVENT_HANDLED = 'X'.
  ENDMETHOD .
*--Handle AFTER REFRESH
  METHOD HANDLE_AFTER_REFRESH .
*    PERFORM HANDLE_AFTER_REFRESH.
  ENDMETHOD .
ENDCLASS.                    "lcl_handle_events IMPLEMENTATION
