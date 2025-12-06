*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

*&---------------------------------------------------------------------*
*&       Class LCL_EVENT_HANDLER
*&---------------------------------------------------------------------*
*        Text
*----------------------------------------------------------------------*
CLASS LCL_EVENT_HANDLER DEFINITION. " FINAL.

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
        IMPORTING E_MODIFIED
                  ET_GOOD_CELLS,

*--To be triggered after hotspot is clicked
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

*--To be triggered after double click on a cell
      HANDLE_DOUBLE_CLICK
        FOR EVENT DOUBLE_CLICK OF CL_GUI_ALV_GRID
        IMPORTING E_ROW
                  E_COLUMN
                  ES_ROW_NO,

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
* In event handler method for event TOOLBAR: Append own functions
* by using event parameter E_OBJECT.
*....................................................................
* E_OBJECT of event TOOLBAR is of type REF TO CL_ALV_EVENT_TOOLBAR_SET.
* This class has got one attribute, namly MT_TOOLBAR, which
** is a table of type TTB_BUTTON. One line of this table is
* defined by the Structure STB_BUTTON (see data deklaration above).
*
* A remark to the flag E_INTERACTIVE:
* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*         'e_interactive' is set, if this event is raised due to
*         the call of 'set_toolbar_interactive' by the user.
*         You can distinguish this way if the event was raised
*         by yourself or by ALV
*         (e.g. in method 'refresh_table_display').
*         An application of this feature is still unknown... :-)

*   Append a separator to normal toolbar
*  APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
*   Append an icon to show booking table
    APPEND VALUE #( FUNCTION  = 'GET_LINE_ETAG'
                    ICON      = ICON_REFRESH
                    QUICKINFO = 'Get Line ETag'
                    TEXT      = 'Get Line ETag'
                    DISABLED  = ABAP_FALSE
                    ) TO E_OBJECT->MT_TOOLBAR.

  ENDMETHOD.


*--Handle User Command
  METHOD HANDLE_USER_COMMAND .
* In event handler method for event USER_COMMAND: Query your
* function codes defined in step 2 and react accordingly.

    CASE E_UCOMM.
      WHEN 'GET_LINE_ETAG'.
*        O_GRID->GET_SELECTED_ROWS( IMPORTING ET_INDEX_ROWS = LT_ROWS ).
*        IF LT_ROWS IS NOT INITIAL.
*          LOOP AT LT_ROWS INTO DATA(LS_ROWS).
*
*            CLEAR INDEX.
*
*            INDEX = LS_ROWS-INDEX.
*            IF LINE_EXISTS( LT_ALV[ INDEX ] ).
*              LS_ALV = LT_ALV[ INDEX ].
*            ENDIF.
*
**          PERFORM POPULATE_POPUP_DATA.
**
**          CALL SCREEN 0100 STARTING AT 1 1.
**          IF POPUP_OK_CODE = 'CANCEL'.
**            RETURN.
**          ENDIF.
*          ENDLOOP.
*        ENDIF.
*      WHEN CL_GUI_ALV_GRID=>MC_FC_REFRESH.
*        PERFORM GET_DATA.
      WHEN OTHERS.
    ENDCASE.

*  IF LOG->IS_EMPTY( ) = ABAP_FALSE.
*    LOG->DISPLAY_AS_POPUP( ).
*  ENDIF.
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
    CALL METHOD CL_GUI_CFW=>FLUSH.

  ENDMETHOD.
*--Handle Data Changed
  METHOD HANDLE_DATA_CHANGED .
*    PERFORM HANDLE_DATA_CHANGED USING ER_DATA_CHANGED  E_ONF4 E_ONF4_BEFORE E_ONF4_AFTER E_UCOMM.
  ENDMETHOD.


*--Handle Data Changed Finished
  METHOD HANDLE_DATA_CHANGED_FINISHED .
*    PERFORM HANDLE_DATA_CHANGED_FINISHED USING E_MODIFIED ET_GOOD_CELLS.
  ENDMETHOD .


*--Handle Hotspot Click
  METHOD HANDLE_HOTSPOT_CLICK.
*    PERFORM HANDLE_HOTSPOT_CLICK USING E_ROW_ID E_COLUMN_ID ES_ROW_NO.
  ENDMETHOD .


*--Handle Double Click
  METHOD HANDLE_DOUBLE_CLICK.


*  CHECK E_COLUMN = 'REQUEST_HEADERS'     OR
*        E_COLUMN = 'RESPONSE_PARAMETERS' OR
*        E_COLUMN = 'REQUEST_BODY'        OR
*        E_COLUMN = 'RESPONSE_BODY'.
*.
*  DATA: LV_CELL_STRING TYPE STRING.
*
***   The event DOUBLE_CLICK provides parameters for row and column
***   of the click. Use row parameter to select a line of the
***   corresponding internal table.
***   read selected row from internal table gt_sflight
*  IF LINE_EXISTS( LT_ALV[ E_ROW-INDEX ] ).
*    LS_ALV = LT_ALV[ E_ROW-INDEX ].
*    ASSIGN COMPONENT E_COLUMN-FIELDNAME OF STRUCTURE LS_ALV TO FIELD-SYMBOL(<FS_CELL_VALUE>).
*    IF <FS_CELL_VALUE> IS NOT INITIAL.
*      LV_CELL_STRING = <FS_CELL_VALUE>.
*      CALL TRANSFORMATION SJSON2HTML SOURCE XML LV_CELL_STRING
*                                     RESULT XML DATA(HTML).
*      CL_ABAP_BROWSER=>SHOW_HTML( HTML_STRING = CL_ABAP_CODEPAGE=>CONVERT_FROM( HTML ) ).
*    ELSE.
*      CASE E_COLUMN.
*        WHEN 'RESPONSE_PARAMETERS'.
*          MESSAGE 'Request Parameters are empty' TYPE 'I'.
*        WHEN 'REQUEST_BODY'.
*          MESSAGE 'Request Body is empty' TYPE 'I'.
*        WHEN 'RESPONSE_BODY'.
*          MESSAGE 'Response Body is empty' TYPE 'I'.
*        WHEN OTHERS.
*      ENDCASE.
*    ENDIF.
*  ENDIF.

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
