class ZCL_XP_HAL_ALV_PROCESSOR definition
  public
  final
  create public .

public section.

  types:
    BEGIN OF TY_LEVEL_INFO,
        LEVEL_NAME TYPE STRING,
        STRUCTURE  TYPE REF TO CL_ABAP_STRUCTDESCR,
        DATA_REF   TYPE REF TO DATA,
      END OF TY_LEVEL_INFO .
  types:
    TT_LEVEL_INFO TYPE STANDARD TABLE OF TY_LEVEL_INFO WITH DEFAULT KEY .

  methods CONSTRUCTOR .
  methods SET_CONTAINER
    importing
      !IO_CONTAINER type ref to CL_GUI_DIALOGBOX_CONTAINER .
*          IO_CONTAINER TYPE REF TO CL_GUI_CONTAINER,
  methods PROCESS_HAL_STRUCTURE
    importing
      !IR_DATA type ref to DATA
      !IV_STRUCTURE_NAME type STRING default 'ROOT'
    returning
      value(RO_SELF) type ref to ZCL_XP_HAL_ALV_PROCESSOR .
  methods DISPLAY .
  methods LAUNCH_BROWSER
    importing
      value(IV_LINK) type STRING .
  methods NAVIGATE_UP .
  methods NAVIGATE_DOWN .
  PRIVATE SECTION.

    DATA MO_CONTAINER TYPE REF TO CL_GUI_DIALOGBOX_CONTAINER .
*      MO_CONTAINER     TYPE REF TO CL_GUI_CONTAINER,
    DATA MO_ALV TYPE REF TO CL_GUI_ALV_GRID .
    DATA MO_TOOLBAR TYPE REF TO CL_GUI_TOOLBAR .
    DATA MT_LEVELS TYPE TT_LEVEL_INFO .
    DATA MV_CURRENT_LEVEL TYPE I VALUE 1 ##NO_TEXT.
    DATA MR_CURRENT_DATA TYPE REF TO DATA .

    METHODS CREATE_DYNAMIC_TABLE_TYPE
      IMPORTING
        !IS_STRUCTURE     TYPE REF TO CL_ABAP_STRUCTDESCR
      RETURNING
        VALUE(RR_TABTYPE) TYPE REF TO CL_ABAP_TABLEDESCR .
    METHODS FLATTEN_STRUCTURE_LEVEL
      IMPORTING
        !IR_DATA            TYPE REF TO DATA
        !IV_LEVEL_NAME      TYPE STRING
      RETURNING
        VALUE(RT_FLAT_DATA) TYPE REF TO DATA .
    METHODS EXTRACT_LINKS_FROM_STRUCTURE
      IMPORTING
        !IR_STRUCTURE TYPE REF TO DATA
      EXPORTING
        !ER_LINKS     TYPE REF TO DATA .
    METHODS GET_STRUCTURE_LEVELS
      IMPORTING
        !IR_DATA   TYPE REF TO DATA
      EXPORTING
        !ET_LEVELS TYPE TT_LEVEL_INFO .
    METHODS BUILD_FIELDCATALOG
      IMPORTING
        !IS_STRUCTURE           TYPE REF TO CL_ABAP_STRUCTDESCR
        !IV_LINKS_FIELD_PRESENT TYPE ABAP_BOOL
      RETURNING
        VALUE(RT_FIELDCAT)      TYPE LVC_T_FCAT .

    METHODS:
*--Adding actions on toolbar
      HANDLE_TOOLBAR
        FOR EVENT TOOLBAR OF CL_GUI_ALV_GRID
        IMPORTING E_OBJECT E_INTERACTIVE,

*--Controlling actions on toolbar
      HANDLE_USER_COMMAND
        FOR EVENT USER_COMMAND OF CL_GUI_ALV_GRID
        IMPORTING E_UCOMM,

      ON_CLOSE
        FOR EVENT CLOSE OF CL_GUI_DIALOGBOX_CONTAINER
        IMPORTING
          !SENDER ,

      ON_HOTSPOT_CLICK
        FOR EVENT HOTSPOT_CLICK OF CL_GUI_ALV_GRID
        IMPORTING
          !E_ROW_ID
          !E_COLUMN_ID.

  methods ON_TOOLBAR_BUTTON
    for event FUNCTION_SELECTED of CL_GUI_TOOLBAR
    importing
      !FCODE .
*
    METHODS CREATE_TOOLBAR .
    METHODS REFRESH_DISPLAY .
ENDCLASS.



CLASS ZCL_XP_HAL_ALV_PROCESSOR IMPLEMENTATION.


  METHOD BUILD_FIELDCATALOG.
    DATA: LS_FCAT         TYPE LVC_S_FCAT,
          LT_COMPONENTS   TYPE CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE,
          LR_LINKS_STRUCT TYPE REF TO CL_ABAP_STRUCTDESCR,
          LT_LINKS_COMP   TYPE CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE.

    LT_COMPONENTS = IS_STRUCTURE->GET_COMPONENTS( ).

    " Extract links structure components if present
    IF IV_LINKS_FIELD_PRESENT = ABAP_TRUE.
      READ TABLE LT_COMPONENTS INTO DATA(LS_LINKS_COMP) WITH KEY NAME = '_LINKS'.
      IF SY-SUBRC = 0 AND LS_LINKS_COMP-TYPE->KIND = CL_ABAP_TYPEDESCR=>KIND_STRUCT.
        LR_LINKS_STRUCT ?= LS_LINKS_COMP-TYPE.
        LT_LINKS_COMP = LR_LINKS_STRUCT->GET_COMPONENTS( ).
      ENDIF.
    ENDIF.

    " Create field catalog entries
    LOOP AT LT_COMPONENTS INTO DATA(LS_COMPONENT).
      " Skip _LINKS structure - we'll process it specially
      IF LS_COMPONENT-NAME = '_LINKS'.
        CONTINUE.
      ENDIF.

      CLEAR LS_FCAT.
      LS_FCAT-FIELDNAME = LS_COMPONENT-NAME.
      LS_FCAT-REF_FIELD = LS_COMPONENT-NAME.
      LS_FCAT-COL_POS   = SY-TABIX.

      " Set field properties based on type
      CASE LS_COMPONENT-TYPE->TYPE_KIND.
        WHEN CL_ABAP_TYPEDESCR=>TYPEKIND_CHAR OR
             CL_ABAP_TYPEDESCR=>TYPEKIND_STRING.
          LS_FCAT-DATATYPE = 'CHAR'.
          LS_FCAT-INTTYPE  = 'C'.
        WHEN CL_ABAP_TYPEDESCR=>TYPEKIND_NUM.
          LS_FCAT-DATATYPE = 'NUMC'.
          LS_FCAT-INTTYPE  = 'N'.
        WHEN CL_ABAP_TYPEDESCR=>TYPEKIND_INT  OR
             CL_ABAP_TYPEDESCR=>TYPEKIND_INT1 OR
             CL_ABAP_TYPEDESCR=>TYPEKIND_INT2 OR
             CL_ABAP_TYPEDESCR=>TYPEKIND_INT8.
          LS_FCAT-DATATYPE = 'INT4'.
          LS_FCAT-INTTYPE  = 'I'.
        WHEN CL_ABAP_TYPEDESCR=>TYPEKIND_FLOAT.
          LS_FCAT-DATATYPE = 'FLTP'.
          LS_FCAT-INTTYPE  = 'F'.
        WHEN CL_ABAP_TYPEDESCR=>TYPEKIND_DATE.
          LS_FCAT-DATATYPE = 'DATS'.
          LS_FCAT-INTTYPE  = 'D'.
        WHEN CL_ABAP_TYPEDESCR=>TYPEKIND_TIME.
          LS_FCAT-DATATYPE = 'TIMS'.
          LS_FCAT-INTTYPE  = 'T'.
        WHEN OTHERS.
          LS_FCAT-DATATYPE = 'CHAR'.
          LS_FCAT-INTTYPE  = 'C'.
      ENDCASE.

      APPEND LS_FCAT TO RT_FIELDCAT.
    ENDLOOP.

    " Now add _LINKS components as hotspot buttons
    IF LINES( LT_LINKS_COMP ) > 0.
      LOOP AT LT_LINKS_COMP INTO DATA(LS_LINK_COMP).
        CLEAR LS_FCAT.
        LS_FCAT-FIELDNAME = LS_LINK_COMP-NAME.
        LS_FCAT-COLTEXT   = |Link: { LS_LINK_COMP-NAME }|.
        LS_FCAT-COL_POS   = LINES( RT_FIELDCAT ) + SY-TABIX.
        LS_FCAT-HOTSPOT   = ABAP_TRUE.
        LS_FCAT-DATATYPE  = 'CHAR'.
        LS_FCAT-INTTYPE   = 'C'.
        LS_FCAT-ICON      = ABAP_TRUE.

        APPEND LS_FCAT TO RT_FIELDCAT.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.


  METHOD CONSTRUCTOR.
    " Initial setup
  ENDMETHOD.


  METHOD CREATE_DYNAMIC_TABLE_TYPE.
    DATA: LO_TABLE_TYPE TYPE REF TO CL_ABAP_TABLEDESCR.

    " Create standard table type based on the input structure
    LO_TABLE_TYPE = CL_ABAP_TABLEDESCR=>CREATE(
      P_LINE_TYPE  = IS_STRUCTURE
      P_TABLE_KIND = CL_ABAP_TABLEDESCR=>TABLEKIND_STD
      P_UNIQUE     = ABAP_FALSE ).

    RR_TABTYPE = LO_TABLE_TYPE.
  ENDMETHOD.


  METHOD CREATE_TOOLBAR.

*    IF MO_TOOLBAR IS INITIAL.
*      CREATE OBJECT MO_TOOLBAR
*        EXPORTING
*          PARENT = MO_CONTAINER.
*
*      " Register event handler
*      SET HANDLER ME->ON_TOOLBAR_BUTTON FOR MO_TOOLBAR.
*    ENDIF.
*
*    " Clear existing buttons
*    MO_TOOLBAR->FREE( ).
*
*    " Add navigation buttons
*    MO_TOOLBAR->ADD_BUTTON(
*      FCODE       = 'NAV_UP'
*      ICON        = ICON_ARROW_LEFT
*      BUTN_TYPE   = CNTB_BTYPE_BUTTON
*      TEXT        = 'Up Level'
*      IS_DISABLED = COND #( WHEN MV_CURRENT_LEVEL <= 1 THEN ABAP_TRUE ELSE ABAP_FALSE ) ).
*
*    " Add current level indicator
*    DATA(LS_CURRENT_LEVEL) = MT_LEVELS[ MV_CURRENT_LEVEL ].
*    MO_TOOLBAR->ADD_BUTTON(
*      FCODE     = 'INFO'
*      ICON      = ICON_ACTIVE_INACTIVE
*      BUTN_TYPE = CNTB_BTYPE_SEP ).
*
*    MO_TOOLBAR->ADD_BUTTON(
*      FCODE     = 'LEVEL_INFO'
*      ICON      = ICON_ACTIVE_INACTIVE
*      BUTN_TYPE = CNTB_BTYPE_BUTTON
**     BUTN_TYPE = CNTB_UNIQUE_ID
**     BUTN_TYPE = CNTB_BTYPE_TEXT
*      TEXT      = |Current: { LS_CURRENT_LEVEL-LEVEL_NAME }| ).
**
  ENDMETHOD.


  METHOD DISPLAY.
    IF MO_CONTAINER IS INITIAL.

*   Predefine window style here without cl_gui_control=>ws_thickframe, otherwise the window cannot be maximized correctly
      DATA(I_STYLE) = CL_GUI_CONTROL=>WS_MINIMIZEBOX. " + CL_GUI_CONTROL=>WS_MAXIMIZEBOX + CL_GUI_CONTROL=>WS_SYSMENU.

*   Determine screen resolution
      DATA(LV_METRIC_FACTORS) = CL_GUI_PROPS_CONSUMER=>CREATE_CONSUMER( )->GET_METRIC_FACTORS( ).

      MO_CONTAINER = NEW CL_GUI_DIALOGBOX_CONTAINER( NO_AUTODEF_PROGID_DYNNR = ABAP_TRUE
                                                     CAPTION                 = |HAL SPEC NAVIGATION|
                                                     TOP                     = 1
                                                     LEFT                    = 1
                                                     WIDTH                   = LV_METRIC_FACTORS-SCREEN-X
                                                     HEIGHT                  = LV_METRIC_FACTORS-SCREEN-Y
                                                     STYLE                   = I_STYLE
                                                     METRIC                  = CL_GUI_DIALOGBOX_CONTAINER=>METRIC_PIXEL ).
*      RAISE EXCEPTION TYPE CX_SY_REF_IS_INITIAL.

      SET HANDLER ME->ON_CLOSE         FOR MO_CONTAINER.
    ENDIF.

    IF MR_CURRENT_DATA IS INITIAL.
      RAISE EXCEPTION TYPE CX_SY_REF_IS_INITIAL.
    ENDIF.

*    " Create toolbar for navigation if multiple levels
*    IF LINES( MT_LEVELS ) > 1.
*      CREATE_TOOLBAR( ).
*    ENDIF.

*    " Create ALV grid if not already created
*    IF MO_ALV IS INITIAL.
*      CREATE OBJECT MO_ALV
*        EXPORTING
*          I_PARENT = MO_CONTAINER.
*
*      " Register events
*      SET HANDLER ME->ON_HOTSPOT_CLICK FOR MO_ALV.
*    ENDIF.

*    " Create ALV grid if not already created
    IF MO_ALV IS INITIAL.
      CREATE OBJECT MO_ALV
        EXPORTING
          I_PARENT = MO_CONTAINER.

      " Register events
      SET HANDLER ME->HANDLE_TOOLBAR               FOR MO_ALV.
      SET HANDLER ME->HANDLE_USER_COMMAND          FOR MO_ALV.
      SET HANDLER ME->ON_HOTSPOT_CLICK FOR MO_ALV.

*    Call method 'set_toolbar_interactive' to raise event TOOLBAR.
      MO_ALV->SET_TOOLBAR_INTERACTIVE( ).
      CL_GUI_CONTROL=>SET_FOCUS( EXPORTING CONTROL = MO_ALV ).

*    Dialogbox-Container fullscreen (maximized) setzen
*      MO_ALV->set_alignment( cl_gui_control=>align_at_left + cl_gui_control=>align_at_right + cl_gui_control=>align_at_top + cl_gui_control=>align_at_bottom ).
    ENDIF.

    " Display current level
    REFRESH_DISPLAY( ).
  ENDMETHOD.


  METHOD EXTRACT_LINKS_FROM_STRUCTURE.
    FIELD-SYMBOLS: <FS_DATA>  TYPE ANY,
                   <FS_LINKS> TYPE ANY.

    ASSIGN IR_STRUCTURE->* TO <FS_DATA>.

    " Try to access _LINKS component
    ASSIGN COMPONENT '_LINKS' OF STRUCTURE <FS_DATA> TO <FS_LINKS>.
    IF SY-SUBRC = 0.
      " Create a reference to the _LINKS structure
      CREATE DATA ER_LINKS LIKE <FS_LINKS>.
      ASSIGN ER_LINKS->* TO FIELD-SYMBOL(<FS_TARGET>).
      <FS_TARGET> = <FS_LINKS>.
    ENDIF.
  ENDMETHOD.


  METHOD FLATTEN_STRUCTURE_LEVEL.
    DATA: LO_STRUCT_DESCR TYPE REF TO CL_ABAP_STRUCTDESCR,
          LO_TABLE_TYPE   TYPE REF TO CL_ABAP_TABLEDESCR,
          LO_NEW_STRUCT   TYPE REF TO CL_ABAP_STRUCTDESCR,
          LT_COMPONENTS   TYPE CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE,
          LT_NEW_COMP     TYPE CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE,
          LS_COMPONENT    TYPE ABAP_COMPONENTDESCR,
          LR_TABLE_DATA   TYPE REF TO DATA,
          LR_NEW_STRUCT   TYPE REF TO DATA,
          LV_HAS_LINKS    TYPE ABAP_BOOL VALUE ABAP_FALSE.

    FIELD-SYMBOLS: <FS_DATA>        TYPE ANY,
                   <FS_COMPONENT>   TYPE ANY,
                   <FS_LINKS>       TYPE ANY,
                   <FS_TABLE>       TYPE STANDARD TABLE,
                   <FS_NEW_STRUCT>  TYPE ANY,
                   <FS_TARGET_COMP> TYPE ANY.

    ASSIGN IR_DATA->* TO <FS_DATA>.

    " Get structure type descriptor
    LO_STRUCT_DESCR ?= CL_ABAP_TYPEDESCR=>DESCRIBE_BY_DATA_REF( IR_DATA ).
    LT_COMPONENTS = LO_STRUCT_DESCR->GET_COMPONENTS( ).

    " First pass: identify and extract _LINKS
    READ TABLE LT_COMPONENTS WITH KEY NAME = '_LINKS' TRANSPORTING NO FIELDS.
    IF SY-SUBRC = 0.
      LV_HAS_LINKS = ABAP_TRUE.
    ENDIF.

    " Create new structure without nested structures except _LINKS
    LOOP AT LT_COMPONENTS INTO LS_COMPONENT WHERE TYPE->TYPE_KIND <> CL_ABAP_TYPEDESCR=>TYPEKIND_STRUCT1
                                              AND TYPE->TYPE_KIND <> CL_ABAP_TYPEDESCR=>TYPEKIND_STRUCT2
                                              OR NAME = '_LINKS'.
      APPEND LS_COMPONENT TO LT_NEW_COMP.
    ENDLOOP.

    " Create new structure type and instance
    LO_NEW_STRUCT = CL_ABAP_STRUCTDESCR=>CREATE( LT_NEW_COMP ).
    CREATE DATA LR_NEW_STRUCT TYPE HANDLE LO_NEW_STRUCT.
    ASSIGN LR_NEW_STRUCT->* TO <FS_NEW_STRUCT>.

    " Copy data from original structure to flattened structure
    LOOP AT LT_NEW_COMP INTO LS_COMPONENT.
      ASSIGN COMPONENT LS_COMPONENT-NAME OF STRUCTURE <FS_DATA> TO <FS_COMPONENT>.
      IF SY-SUBRC = 0.
        ASSIGN COMPONENT LS_COMPONENT-NAME OF STRUCTURE <FS_NEW_STRUCT> TO <FS_TARGET_COMP>.
        IF SY-SUBRC = 0.
          <FS_TARGET_COMP> = <FS_COMPONENT>.
        ENDIF.
      ENDIF.
    ENDLOOP.

    " Create table type based on new structure
    LO_TABLE_TYPE = CREATE_DYNAMIC_TABLE_TYPE( LO_NEW_STRUCT ).

    " Create table data
    CREATE DATA LR_TABLE_DATA TYPE HANDLE LO_TABLE_TYPE.
    ASSIGN LR_TABLE_DATA->* TO <FS_TABLE>.

    " Add the structure as a row
    APPEND <FS_NEW_STRUCT> TO <FS_TABLE>.

    RT_FLAT_DATA = LR_TABLE_DATA.
  ENDMETHOD.


  METHOD GET_STRUCTURE_LEVELS.
    DATA: LO_STRUCT_DESCR TYPE REF TO CL_ABAP_STRUCTDESCR,
          LO_TYPE         TYPE REF TO CL_ABAP_TYPEDESCR,
          LT_COMPONENTS   TYPE CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE,
          LS_LEVEL        TYPE TY_LEVEL_INFO,
          LR_FIELD_VALUE  TYPE REF TO DATA,
          LR_LINKS        TYPE REF TO DATA.

    FIELD-SYMBOLS: <FS_DATA>      TYPE ANY,
                   <FS_COMPONENT> TYPE ANY,
                   <FS_LINKS>     TYPE ANY.

    ASSIGN IR_DATA->* TO <FS_DATA>.

    " Get structure type descriptor
    LO_TYPE = CL_ABAP_TYPEDESCR=>DESCRIBE_BY_DATA_REF( IR_DATA ).

    IF LO_TYPE->KIND <> CL_ABAP_TYPEDESCR=>KIND_STRUCT.
      RETURN.
    ENDIF.

    LO_STRUCT_DESCR ?= LO_TYPE.
    LT_COMPONENTS = LO_STRUCT_DESCR->GET_COMPONENTS( ).

    " Check if this structure has _LINKS
    READ TABLE LT_COMPONENTS WITH KEY NAME = '_LINKS' TRANSPORTING NO FIELDS.
    IF SY-SUBRC = 0.
      " Add this level to our levels collection
      LS_LEVEL-LEVEL_NAME = LO_STRUCT_DESCR->GET_RELATIVE_NAME( ).
      LS_LEVEL-STRUCTURE = LO_STRUCT_DESCR.
      LS_LEVEL-DATA_REF = IR_DATA.
      APPEND LS_LEVEL TO ET_LEVELS.

      " Get the _LINKS field
      ASSIGN COMPONENT '_LINKS' OF STRUCTURE <FS_DATA> TO <FS_LINKS>.
      IF SY-SUBRC = 0.
        " Process the _LINKS structure for potential nested levels
        CREATE DATA LR_LINKS LIKE <FS_LINKS>.
        ASSIGN LR_LINKS->* TO <FS_COMPONENT>.
        <FS_COMPONENT> = <FS_LINKS>.

        " Recursively check for nested HAL structures in _LINKS
        GET_STRUCTURE_LEVELS(
          EXPORTING
            IR_DATA   = LR_LINKS
          IMPORTING
            ET_LEVELS = ET_LEVELS ).
      ENDIF.
    ENDIF.

    " Also check other structure components for potential HAL nesting
    LOOP AT LT_COMPONENTS INTO DATA(LS_COMPONENT) WHERE TYPE->TYPE_KIND = CL_ABAP_TYPEDESCR=>TYPEKIND_STRUCT1
                                                     OR TYPE->TYPE_KIND = CL_ABAP_TYPEDESCR=>TYPEKIND_STRUCT2.
      ASSIGN COMPONENT LS_COMPONENT-NAME OF STRUCTURE <FS_DATA> TO <FS_COMPONENT>.
      IF SY-SUBRC = 0.
        CREATE DATA LR_FIELD_VALUE LIKE <FS_COMPONENT>.
        ASSIGN LR_FIELD_VALUE->* TO FIELD-SYMBOL(<FS_FIELD_VALUE>).
        <FS_FIELD_VALUE> = <FS_COMPONENT>.

        " Recursively check nested structures
        GET_STRUCTURE_LEVELS(
          EXPORTING
            IR_DATA   = LR_FIELD_VALUE
          IMPORTING
            ET_LEVELS = ET_LEVELS ).
      ENDIF.
    ENDLOOP.
  ENDMETHOD.


  METHOD HANDLE_TOOLBAR.

*   Create toolbar for navigation if multiple levels
    CHECK LINES( MT_LEVELS ) > 1.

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

**   Append a separator to normal toolbar
**  APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
**   Append an icon to show booking table
*    APPEND VALUE #( FUNCTION  = CL_GUI_ALV_GRID=>MC_FC_REFRESH
*                    ICON      = ICON_REFRESH
*                    QUICKINFO = 'Refresh Log'
*                    TEXT      = 'Refresh'
*                    DISABLED  = ABAP_FALSE
*                    ) TO E_OBJECT->MT_TOOLBAR.


    " Add navigation buttons
    MO_TOOLBAR->ADD_BUTTON(
      FCODE       = 'NAV_UP'
      ICON        = ICON_ARROW_LEFT
      BUTN_TYPE   = CNTB_BTYPE_BUTTON
      TEXT        = 'Up Level'
      IS_DISABLED = COND #( WHEN MV_CURRENT_LEVEL <= 1 THEN ABAP_TRUE ELSE ABAP_FALSE ) ).

    " Add current level indicator
    DATA(LS_CURRENT_LEVEL) = MT_LEVELS[ MV_CURRENT_LEVEL ].
    MO_TOOLBAR->ADD_BUTTON(
      FCODE     = 'INFO'
      ICON      = ICON_ACTIVE_INACTIVE
      BUTN_TYPE = CNTB_BTYPE_SEP ).

    MO_TOOLBAR->ADD_BUTTON(
      FCODE     = 'LEVEL_INFO'
      ICON      = ICON_ACTIVE_INACTIVE
      BUTN_TYPE = CNTB_BTYPE_BUTTON
*     BUTN_TYPE = CNTB_UNIQUE_ID
*     BUTN_TYPE = CNTB_BTYPE_TEXT
      TEXT      = |Current: { LS_CURRENT_LEVEL-LEVEL_NAME }| ).

  ENDMETHOD.


  METHOD HANDLE_USER_COMMAND.

* In event handler method for event USER_COMMAND: Query your
* function codes defined in step 2 and react accordingly.
    CASE E_UCOMM.
     WHEN 'NAV_UP'.
        NAVIGATE_UP( ).
     WHEN 'NAV_DOWN'.
        NAVIGATE_DOWN( ).
      WHEN 'ZUPDATE'.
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

    CALL METHOD CL_GUI_CFW=>FLUSH.

  ENDMETHOD.


  METHOD LAUNCH_BROWSER.
    " This method is implemented in the second assignment
  ENDMETHOD.


  METHOD NAVIGATE_DOWN.
    DATA: LV_FOUND TYPE ABAP_BOOL VALUE ABAP_FALSE,
          LV_INDEX TYPE I.

    DESCRIBE TABLE MT_LEVELS LINES DATA(LV_DEEPEST_LEVEL).
    " Find the target level in our levels table
    IF MV_CURRENT_LEVEL LE LV_DEEPEST_LEVEL.
      MV_CURRENT_LEVEL = MV_CURRENT_LEVEL - 1.
      REFRESH_DISPLAY( ).
    ENDIF.
    IF LV_FOUND = ABAP_TRUE.
      REFRESH_DISPLAY( ).
    ENDIF.
  ENDMETHOD.


  METHOD NAVIGATE_UP.
    IF MV_CURRENT_LEVEL > 1.
      MV_CURRENT_LEVEL = MV_CURRENT_LEVEL - 1.
      REFRESH_DISPLAY( ).
    ENDIF.
  ENDMETHOD.


  METHOD ON_CLOSE.
    IF SENDER IS NOT INITIAL.
      SENDER->FREE( ).
    ENDIF.
  ENDMETHOD.


  METHOD ON_HOTSPOT_CLICK.
    DATA: LR_TABLE_DATA  TYPE REF TO DATA,
          LR_CURRENT_ROW TYPE REF TO DATA,
          LR_LINKS       TYPE REF TO DATA,
          LV_LINK_VALUE  TYPE STRING.

    FIELD-SYMBOLS: <FS_TABLE> TYPE STANDARD TABLE,
                   <FS_ROW>   TYPE ANY,
                   <FS_CELL>  TYPE ANY,
                   <FS_LINKS> TYPE ANY,
                   <FS_LINK>  TYPE ANY.

    DATA(LS_CURRENT_LEVEL) = MT_LEVELS[ MV_CURRENT_LEVEL ].

    " Get the current data
    LR_TABLE_DATA = FLATTEN_STRUCTURE_LEVEL(
      IR_DATA       = LS_CURRENT_LEVEL-DATA_REF
      IV_LEVEL_NAME = LS_CURRENT_LEVEL-LEVEL_NAME ).

    ASSIGN LR_TABLE_DATA->* TO <FS_TABLE>.

    " Get the row
    READ TABLE <FS_TABLE> INDEX E_ROW_ID-INDEX ASSIGNING <FS_ROW>.
    IF SY-SUBRC <> 0.
      RETURN.
    ENDIF.

    " Get column value
    ASSIGN COMPONENT E_COLUMN_ID-FIELDNAME OF STRUCTURE <FS_ROW> TO <FS_CELL>.
    IF SY-SUBRC <> 0.
      RETURN.
    ENDIF.

    " Extract link value
    LV_LINK_VALUE = <FS_CELL>.

    " Launch browser - call second assignment function
    LAUNCH_BROWSER( LV_LINK_VALUE ).
  ENDMETHOD.


  METHOD ON_TOOLBAR_BUTTON.
    CASE FCODE.
      WHEN 'NAV_UP'.
        NAVIGATE_UP( ).
    ENDCASE.
  ENDMETHOD.


  METHOD PROCESS_HAL_STRUCTURE.
    DATA: LO_STRUCT_DESCR TYPE REF TO CL_ABAP_STRUCTDESCR,
          LO_TYPE         TYPE REF TO CL_ABAP_TYPEDESCR.

    " Get structure type descriptor
    LO_TYPE = CL_ABAP_TYPEDESCR=>DESCRIBE_BY_DATA_REF( IR_DATA ).

    IF LO_TYPE->KIND <> CL_ABAP_TYPEDESCR=>KIND_STRUCT.
      RAISE EXCEPTION TYPE CX_SY_MOVE_CAST_ERROR.
    ENDIF.

    LO_STRUCT_DESCR ?= LO_TYPE.

    " Store the initial data reference
    MR_CURRENT_DATA = IR_DATA.

    " Get all levels in the HAL structure
    GET_STRUCTURE_LEVELS(
      EXPORTING
        IR_DATA   = IR_DATA
      IMPORTING
        ET_LEVELS = MT_LEVELS ).

    " Add the root level if not already in the levels table
    IF LINES( MT_LEVELS ) = 0.
      DATA: LS_LEVEL TYPE TY_LEVEL_INFO.
      LS_LEVEL-LEVEL_NAME = IV_STRUCTURE_NAME.
      LS_LEVEL-STRUCTURE  = LO_STRUCT_DESCR.
      LS_LEVEL-DATA_REF   = IR_DATA.
      APPEND LS_LEVEL TO MT_LEVELS.
    ENDIF.

    " Set current level to the first/root
    MV_CURRENT_LEVEL = 1.

    RO_SELF = ME.
  ENDMETHOD.


  METHOD REFRESH_DISPLAY.
    DATA: LR_TABLE_DATA TYPE REF TO DATA,
          LT_FIELDCAT   TYPE LVC_T_FCAT,
          LS_LAYOUT     TYPE LVC_S_LAYO,
          LS_VARIANT    TYPE DISVARIANT,
          LR_LINKS      TYPE REF TO DATA,
          LV_HAS_LINKS  TYPE ABAP_BOOL VALUE ABAP_FALSE.

    DATA(LS_CURRENT_LEVEL) = MT_LEVELS[ MV_CURRENT_LEVEL ].

    " Extract _LINKS if present
    EXTRACT_LINKS_FROM_STRUCTURE(
      EXPORTING
        IR_STRUCTURE = LS_CURRENT_LEVEL-DATA_REF
      IMPORTING
        ER_LINKS     = LR_LINKS ).

    IF LR_LINKS IS NOT INITIAL.
      LV_HAS_LINKS = ABAP_TRUE.
    ENDIF.

    " Flatten the current level structure for ALV display
    LR_TABLE_DATA = FLATTEN_STRUCTURE_LEVEL(
      IR_DATA       = LS_CURRENT_LEVEL-DATA_REF
      IV_LEVEL_NAME = LS_CURRENT_LEVEL-LEVEL_NAME ).

    " Build field catalog
    LT_FIELDCAT = BUILD_FIELDCATALOG(
      IS_STRUCTURE           = LS_CURRENT_LEVEL-STRUCTURE
      IV_LINKS_FIELD_PRESENT = LV_HAS_LINKS ).

    " Set layout options
    LS_LAYOUT-CWIDTH_OPT = 'X'.
    LS_LAYOUT-ZEBRA      = 'X'.
    LS_LAYOUT-SEL_MODE   = 'A'.
*    LS_LAYOUT-   = 'X'.

    " Set variant
    LS_VARIANT-REPORT = SY-REPID.
    LS_VARIANT-HANDLE = 'HAL_ALV'.

*    " Update toolbar if needed
*    IF LINES( MT_LEVELS ) > 1.
*      CREATE_TOOLBAR( ).
*    ENDIF.

    " Display ALV grid
    MO_ALV->SET_TABLE_FOR_FIRST_DISPLAY(
      EXPORTING
        I_BYPASSING_BUFFER = ABAP_TRUE
        I_SAVE             = 'A'
        IS_LAYOUT          = LS_LAYOUT
        IS_VARIANT         = LS_VARIANT

      CHANGING
        IT_OUTTAB          = LR_TABLE_DATA->*
        IT_FIELDCATALOG    = LT_FIELDCAT ).
  ENDMETHOD.


  METHOD SET_CONTAINER.
    ME->MO_CONTAINER = IO_CONTAINER.
  ENDMETHOD.
ENDCLASS.
