*&---------------------------------------------------------------------*
*& Module STATUS_2000 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE STATUS_2000 OUTPUT.
  SET PF-STATUS 'STANDARD'.
  SET TITLEBAR  'TITLE_2000'.

  IF  O_DOCKING IS INITIAL.
    CREATE OBJECT O_DOCKING
      EXPORTING
        REPID                       = SY-REPID                                   " Report to Which This Docking Control is Linked
        DYNNR                       = '2000'                                     " Screen to Which This Docking Control is Linked
        SIDE                        = CL_GUI_DOCKING_CONTAINER=>DOCK_AT_LEFT     " Side to Which Control is Docked
        EXTENSION                   = 2000                                       " Control Extension
      EXCEPTIONS
        CNTL_ERROR                  = 1                                          " Invalid Parent Control
        CNTL_SYSTEM_ERROR           = 2                                          " System Error
        CREATE_ERROR                = 3                                          " Create Error
        LIFETIME_ERROR              = 4                                          " Lifetime Error
        LIFETIME_DYNPRO_DYNPRO_LINK = 5                                          " LIFETIME_DYNPRO_DYNPRO_LINK
        OTHERS                      = 6.
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
  ENDIF.

  IF O_GRID IS INITIAL.

    PERFORM GET_DATA.

    CREATE OBJECT O_GRID
      EXPORTING
        I_PARENT          = O_DOCKING
      EXCEPTIONS
        ERROR_CNTL_CREATE = 1
        ERROR_CNTL_INIT   = 2
        ERROR_CNTL_LINK   = 3
        ERROR_DP_CREATE   = 4
        OTHERS            = 5.

    CREATE OBJECT O_LOG
      EXPORTING
        I_CONTAINER   = O_DOCKING
        I_CALLING_ALV = O_GRID.
  ENDIF.

  GS_VARIANT-REPORT = SY-REPID.

  PERFORM PREPARE_FIELD_CATALOG CHANGING GT_FIELDCAT.
  PERFORM PREPARE_LAYOUT        CHANGING GS_LAYOUT.
  PERFORM PREPARE_SORT_TABLE    CHANGING GT_SORT.
  PERFORM PREPARE_FILTER_TABLE  CHANGING GT_FILT.
  PERFORM EXCLUDE_TOOLBAR       CHANGING GT_TOOLBAR.

  CALL METHOD O_GRID->SET_TABLE_FOR_FIRST_DISPLAY
    EXPORTING
      I_BUFFER_ACTIVE               = 'X'
      IS_VARIANT                    = GS_VARIANT
      I_SAVE                        = 'A'
      I_DEFAULT                     = 'X'
      IS_LAYOUT                     = GS_LAYOUT
      IT_TOOLBAR_EXCLUDING          = GT_TOOLBAR
    CHANGING
      IT_OUTTAB                     = LT_ALV
      IT_FIELDCATALOG               = GT_FIELDCAT
      IT_SORT                       = GT_SORT
      IT_FILTER                     = GT_FILT
    EXCEPTIONS
      INVALID_PARAMETER_COMBINATION = 1
      PROGRAM_ERROR                 = 2
      TOO_MANY_LINES                = 3
      OTHERS                        = 4.
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
      WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

  DATA GR_EVENT_HANDLER TYPE REF TO LCL_EVENT_HANDLER.

*--Creating an instance for the event handler
  IF GR_EVENT_HANDLER IS INITIAL.
    CREATE OBJECT GR_EVENT_HANDLER.
  ENDIF.

*--Registering handler methods to handle ALV Grid events
  SET HANDLER GR_EVENT_HANDLER->HANDLE_TOOLBAR               FOR O_GRID.
  SET HANDLER GR_EVENT_HANDLER->HANDLE_USER_COMMAND          FOR O_GRID.
*  SET HANDLER GR_EVENT_HANDLER->HANDLE_DATA_CHANGED          FOR O_GRID.
*  SET HANDLER GR_EVENT_HANDLER->HANDLE_DATA_CHANGED_FINISHED FOR O_GRID.
  SET HANDLER GR_EVENT_HANDLER->HANDLE_DOUBLE_CLICK          FOR O_GRID.
*  SET HANDLER GR_EVENT_HANDLER->HANDLE_HOTSPOT_CLICK         FOR O_GRID.
*  SET HANDLER GR_EVENT_HANDLER->HANDLE_F4_HELP               FOR O_GRID.
  SET HANDLER GR_EVENT_HANDLER->HANDLE_AFTER_REFRESH         FOR O_GRID.

** Call method 'set_toolbar_interactive' to raise event TOOLBAR.
  O_GRID->SET_TOOLBAR_INTERACTIVE( ).
*  O_GRID->REGISTER_EDIT_EVENT( I_EVENT_ID = CL_GUI_ALV_GRID=>MC_EVT_MODIFIED ).
*  O_GRID->REGISTER_EDIT_EVENT( I_EVENT_ID = CL_GUI_ALV_GRID=>MC_EVT_ENTER ).
  CL_GUI_CONTROL=>SET_FOCUS( EXPORTING CONTROL = O_GRID ).

ENDMODULE.
