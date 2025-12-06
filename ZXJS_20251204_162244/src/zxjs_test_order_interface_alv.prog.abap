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
    PERFORM HANDLE_TOOLBAR USING E_OBJECT E_INTERACTIVE .
  ENDMETHOD.
*--Handle User Command
  METHOD HANDLE_USER_COMMAND .
    PERFORM HANDLE_USER_COMMAND USING E_UCOMM  .
  ENDMETHOD.
*--Handle Data Changed
  METHOD HANDLE_DATA_CHANGED .
    PERFORM HANDLE_DATA_CHANGED USING ER_DATA_CHANGED  E_ONF4 E_ONF4_BEFORE E_ONF4_AFTER E_UCOMM.
  ENDMETHOD.
*--Handle Data Changed Finished
  METHOD HANDLE_DATA_CHANGED_FINISHED .
    PERFORM HANDLE_DATA_CHANGED_FINISHED USING E_MODIFIED ET_GOOD_CELLS .
  ENDMETHOD .
*--Handle Button Click
  METHOD HANDLE_BUTTON_CLICK.
    PERFORM HANDLE_BUTTON_CLICK USING ES_COL_ID ES_ROW_NO.
  ENDMETHOD .
*--Handle Double Click
  METHOD HANDLE_DOUBLE_CLICK.
    PERFORM HANDLE_DOUBLE_CLICK USING E_ROW	E_COLUMN ES_ROW_NO.
  ENDMETHOD .
*--Handle Hotspot Click
  METHOD HANDLE_HOTSPOT_CLICK.
    PERFORM HANDLE_HOTSPOT_CLICK USING E_ROW_ID E_COLUMN_ID ES_ROW_NO.
  ENDMETHOD .
*--Handle F4 VALUE HELP
  METHOD HANDLE_F4_HELP .
    PERFORM HANDLE_F4_VALUEHELP USING E_FIELDNAME E_FIELDVALUE ES_ROW_NO ER_EVENT_DATA ET_BAD_CELLS E_DISPLAY.
    ER_EVENT_DATA->M_EVENT_HANDLED = 'X'.
  ENDMETHOD .
*--Handle AFTER REFRESH
  METHOD HANDLE_AFTER_REFRESH .
    PERFORM HANDLE_AFTER_REFRESH.
  ENDMETHOD .
ENDCLASS.                    "lcl_handle_events IMPLEMENTATION
