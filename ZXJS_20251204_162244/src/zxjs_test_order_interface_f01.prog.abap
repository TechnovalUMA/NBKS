*&---------------------------------------------------------------------*
*& Form GET_DATA
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM GET_DATA .

  LS_ORD_SRCH_DATA = VALUE #(
                              BUKRS     = BUKRS
                              AUFART    = AUFART
                              ENGINE    = ENGINE
                              VBELN     = VBELN
                              VHVIN     = VHVIN
                              LICPL     = LICPL
                              KUNNR     = KUNNR
                              DATE_FROM = DATE_F
                              DATE_TO   = DATE_T
  ).

  CALL FUNCTION '/DBE/ORD_RFC_GETLIST'
    EXPORTING
      IS_SEARCH_DATA_RFC = LS_ORD_SRCH_DATA
      IV_MAX_ROWS        = 10000
    TABLES
      ET_ORDERLIST_RFC   = LT_ORD_GETLIST.

  LT_ALV_2000 = CORRESPONDING #( LT_ORD_GETLIST ).

  LOOP AT LT_ALV_2000 ASSIGNING <LS_ALV_2000>.
    <LS_ALV_2000> = VALUE #( BASE <LS_ALV_2000>
                             SEARCH          = ICON_EXECUTE_OBJECT
                             READ            = ICON_EXECUTE_OBJECT
                             DELETE          = ICON_EXECUTE_OBJECT
                             UPDATE          = ICON_EXECUTE_OBJECT
                             SYNC            = ICON_EXECUTE_OBJECT
                             CREATE_BY_REF   = ICON_EXECUTE_OBJECT
                             UPDATE_ORDER    = ICON_EXECUTE_OBJECT
                             UPDATE_CUSTOMER = ICON_EXECUTE_OBJECT
                             UPDATE_BAM      = ICON_EXECUTE_OBJECT
                             CANCEL          = ICON_EXECUTE_OBJECT
                             MIGRATE         = ICON_EXECUTE_OBJECT
                             ARCHIVE         = ICON_EXECUTE_OBJECT
                             LINK            = ICON_EXECUTE_OBJECT
                             UNLINK          = ICON_EXECUTE_OBJECT
                           ).
  ENDLOOP.

*  BREAK-POINT.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_TOOLBAR
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_OBJECT
*&      --> E_INTERACTIVE
*&---------------------------------------------------------------------*
FORM HANDLE_TOOLBAR  USING    E_OBJECT TYPE REF TO CL_ALV_EVENT_TOOLBAR_SET
                              E_INTERACTIVE TYPE CHAR01.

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

  CASE SY-DYNNR.
    WHEN '2000'.
*   Append a separator to normal toolbar
      APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
      APPEND VALUE #( FUNCTION  = 'TOGGLE_HTML_LOG'
                      ICON      = ICON_ACTIVE_INACTIVE
                      QUICKINFO = 'Show API Response HTML Log'
                      TEXT      = 'Show API Response HTML Log'
                      DISABLED  = ABAP_FALSE ) TO E_OBJECT->MT_TOOLBAR.

*   Append a separator to normal toolbar
      APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
      APPEND VALUE #( FUNCTION  = 'API_MONITOR'
                      ICON      = ICON_VIEW_TABLE
                      QUICKINFO = 'Display API Monitor'
                      TEXT      = 'Display API Monitor'
                      DISABLED  = ABAP_FALSE ) TO E_OBJECT->MT_TOOLBAR.

*   Append a separator to normal toolbar
      APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
      APPEND VALUE #( FUNCTION  = 'GET_ALL_XJS_JOBS'
                      ICON      = ICON_VIEW_TABLE
                      QUICKINFO = 'Display XJS Jobs'
                      TEXT      = 'Display XJS Jobs'
                      DISABLED  = ABAP_FALSE ) TO E_OBJECT->MT_TOOLBAR.
    WHEN OTHERS.
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_USER_COMMAND
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_UCOMM
*&---------------------------------------------------------------------*
FORM HANDLE_USER_COMMAND  USING    E_UCOMM.
  DATA: SELTAB       TYPE TABLE OF RSPARAMS,
        LV_API_LOGID TYPE ZXP_DE_LOG_ID.
  CASE SY-DYNNR.
    WHEN '2000'.
      REFRESH: SELTAB.
      CASE E_UCOMM.
        WHEN 'TOGGLE_HTML_LOG'.
          IF APILOG = ABAP_TRUE.
            APILOG = ABAP_FALSE.
            MESSAGE 'Display Response in HTML Log Off' TYPE 'S'.
          ELSE.
            APILOG = ABAP_TRUE.
            MESSAGE 'Display Response in HTML Log On' TYPE 'S'.
          ENDIF.
        WHEN 'API_MONITOR'.
          GET PARAMETER ID 'ZXJS_LOGID' FIELD LV_API_LOGID.
          SELTAB = VALUE #(
            ( SELNAME = 'BUKRS'  KIND = 'P' SIGN = 'I' OPTION = 'EQ'  LOW = BUKRS  HIGH = '' )
            ( SELNAME = 'SERVER' KIND = 'P' SIGN = 'I' OPTION = 'EQ'  LOW = SERVER HIGH = '' )
*            ( SELNAME = 'LOGID'  KIND = 'S' SIGN = 'I' OPTION = 'EQ'  LOW = SERVER HIGH = LV_API_LOGID )
          ).

          SUBMIT ZXJS_API_MONITOR_REPORT WITH SELECTION-TABLE SELTAB AND RETURN.
        WHEN 'GET_ALL_XJS_JOBS'.
*          CALL SELECTION-SCREEN 3000.
**          CALL SELECTION-SCREEN 200 STARTING AT 5 5 ENDING AT 90 25.
*
*          IF SY-UNAME = 'AHMED.NASR'.
*            BREAK-POINT.
*          ENDIF.

          OK_CODE = 'GET_ALL_XJS_JOBS'.
          PERFORM LIST_XENTRY_JOBS.

        WHEN OTHERS.
      ENDCASE.
    WHEN OTHERS.
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_DATA_CHANGED
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> ER_DATA_CHANGED
*&---------------------------------------------------------------------*
FORM HANDLE_DATA_CHANGED  USING  ER_DATA_CHANGED TYPE REF TO CL_ALV_CHANGED_DATA_PROTOCOL
                                 E_ONF4          TYPE CHAR01
                                 E_ONF4_BEFORE   TYPE CHAR01
                                 E_ONF4_AFTER    TYPE CHAR01
                                 E_UCOMM         TYPE SY-UCOMM  .
*&---------------------------------------------------------------------*
  DATA: LS_MOD_CELL TYPE LVC_S_MODI,
        LV_VALUE    TYPE LVC_VALUE,
        LV_DEC_VAL  TYPE P LENGTH 16 DECIMALS 2 VALUE 0.
*&---------------------------------------------------------------------*
  SORT ER_DATA_CHANGED->MT_MOD_CELLS BY ROW_ID.
*&---------------------------------------------------------------------*
  LOOP AT ER_DATA_CHANGED->MT_MOD_CELLS INTO LS_MOD_CELL.
    CASE LS_MOD_CELL-FIELDNAME.
*      WHEN 'FIELDNAME' OR
*           'FIELDNAME1'.
*        LV_DEC_VAL = LS_MOD_CELL-VALUE.
*        ER_DATA_CHANGED->MODIFY_CELL(
*          EXPORTING
*            I_ROW_ID    = LS_MOD_CELL-ROW_ID
*            I_FIELDNAME = LS_MOD_CELL-FIELDNAME
*            I_VALUE     = LV_DEC_VAL ).
      WHEN OTHERS.
        ER_DATA_CHANGED->MODIFY_CELL(
          EXPORTING
            I_ROW_ID    = LS_MOD_CELL-ROW_ID
            I_FIELDNAME = LS_MOD_CELL-FIELDNAME
            I_VALUE     = LS_MOD_CELL-VALUE ).
    ENDCASE.
  ENDLOOP.  " END OF LOOP ON MODIFIED CELLS
*&---------------------------------------------------------------------*
*  ER_DATA_CHANGED->MODIFY_CELL(
*    EXPORTING
*      I_ROW_ID    = LS_MOD_CELL-ROW_ID
*      I_FIELDNAME = 'MODIFIED'
*      I_VALUE     = 'X' ).
*&---------------------------------------------------------------------*
  CASE SY-DYNNR.
    WHEN '2000'.
      IF LINE_EXISTS( LT_ALV_2000[ LS_MOD_CELL-ROW_ID ] ).
        ASSIGN LT_ALV_2000[ LS_MOD_CELL-ROW_ID ] TO <LS_ALV_2000>.
        <LS_ALV_2000>-MODIFIED = 'X'.
      ENDIF.
    WHEN '2100'.
      IF LINE_EXISTS( LT_ALV_2100[ LS_MOD_CELL-ROW_ID ] ).
        ASSIGN LT_ALV_2100[ LS_MOD_CELL-ROW_ID ] TO <LS_ALV_2100>.
        <LS_ALV_2100>-MODIFIED = 'X'.
      ENDIF.
    WHEN '3000'.
      IF LINE_EXISTS( LT_ALV_3000[ LS_MOD_CELL-ROW_ID ] ).
        ASSIGN LT_ALV_3000[ LS_MOD_CELL-ROW_ID ] TO <LS_ALV_3000>.
        <LS_ALV_3000>-MODIFIED = 'X'.
      ENDIF.
    WHEN OTHERS.
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_DATA_CHANGED_FINISHED
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_MODIFIED
*&---------------------------------------------------------------------*
FORM HANDLE_DATA_CHANGED_FINISHED  USING  E_MODIFIED    TYPE  CHAR01
                                          ET_GOOD_CELLS TYPE  LVC_T_MODI.
  CASE SY-DYNNR.
    WHEN '2000'.
    WHEN '2100'.
    WHEN '3000'.
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_F4_VALUEHELP
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_FIELDNAME
*&      --> E_FIELDVALUE
*&      --> ES_ROW_NO
*&      --> ER_EVENT_DATA
*&      --> ET_BAD_CELLS
*&      --> E_DISPLAY
*&---------------------------------------------------------------------*
FORM HANDLE_F4_VALUEHELP  USING    E_FIELDNAME   TYPE LVC_FNAME
                                   E_FIELDVALUE  TYPE LVC_VALUE
                                   ES_ROW_NO     TYPE LVC_S_ROID
                                   ER_EVENT_DATA TYPE REF TO CL_ALV_EVENT_DATA
                                   ET_BAD_CELLS  TYPE LVC_T_MODI
                                   E_DISPLAY     TYPE CHAR01.
  CASE SY-DYNNR.
    WHEN '2000'.
    WHEN '2100'.
    WHEN '3000'.
  ENDCASE.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form HANDLE_BUTTON_CLICK
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> ES_COL_ID
*&      --> ES_ROW_NO
*&---------------------------------------------------------------------*
FORM HANDLE_BUTTON_CLICK  USING    ES_COL_ID TYPE	LVC_S_COL
                                   ES_ROW_NO TYPE	LVC_S_ROID.

*  DATA OBJTXT LIKE SOLISTI1 OCCURS 0 WITH HEADER LINE.
  CASE SY-DYNNR.
    WHEN '2000'.
      IF LINE_EXISTS( LT_ALV_2000[ ES_ROW_NO-ROW_ID ] ).
        LS_ALV_2000 = LT_ALV_2000[ ES_ROW_NO-ROW_ID ].

        CALL FUNCTION '/DBE/ORD_RFC_GETDETAIL'
          EXPORTING
            IV_VBELN         = LS_ALV_2000-VBELN
          IMPORTING
            ES_VBAK_RFC      = ES_VBAK_RFC
          TABLES
            ET_JOB_RFC       = ET_JOB_RFC
            ET_TASK_RFC      = ET_TASK_RFC
            ET_TASKSCH_RFC   = ET_TASKSCH_RFC
            ET_VBAP_RFC      = ET_VBAP_RFC
            ET_VBEP_RFC      = ET_VBEP_RFC
            ET_SPLHDR_RFC    = ET_SPLHDR_RFC
            ET_SPLIT_RFC     = ET_SPLIT_RFC
            ET_VBPA_RFC      = ET_VBPA_RFC
            ET_LTEXT_RFC     = ET_LTEXT_RFC
            ET_EXTENSION_OUT = ET_EXTENSION_OUT
            ET_RETURN        = ET_RETURN.
      ENDIF.

      OK_CODE = SY-UCOMM = ES_COL_ID-FIELDNAME.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      CASE ES_COL_ID-FIELDNAME.
        WHEN 'SEARCH'.
          PERFORM LIST_XENTRY_JOBS.
        WHEN 'READ'.
          PERFORM READ_XENTRY_JOB CHANGING IDENTIFIER.
        WHEN 'DELETE'.
          PERFORM DELETE_XENTRY_JOB.
        WHEN 'UPDATE'.
        WHEN 'SYNC'.
          PERFORM SYNC_FROM_XJS.
        WHEN 'CREATE_BY_REF'.
          PERFORM CREATE_BY_REF_XENTRY_JOB.
        WHEN 'UPDATE_ORDER'.
          PERFORM UPDATE_ORDER_XENTRY_JOB.
        WHEN 'UPDATE_CUSTOMER'.
          PERFORM UPDATE_CUSTOMER_XENTRY_JOB.
        WHEN 'UPDATE_BAM'.
          PERFORM UPDATE_BAM_XENTRY_JOB.
        WHEN 'CANCEL'.
          PERFORM CANCEL_XENTRY_JOB.
        WHEN 'MIGRATE'.
          PERFORM MIGRATE_XENTRY_JOB.
        WHEN 'ARCHIVE'.
          PERFORM ARCHIVE_XENTRY_JOB.
        WHEN 'LINK'.
          PERFORM LINK_XENTRY_JOB.
        WHEN 'UNLINK'.
          PERFORM UNLINK_XENTRY_JOB.
        WHEN OTHERS.
      ENDCASE.

**      IF CLICKED ON POST/PUT OPERATIONS THEN YOU NEED TO DISPLAY POPUP WITH LONG TEXT EDITOR
**      PREFILLED WITH JSON REQUEST BODY TO BE MODIFIED THEN SENT DIRECTLY A REQUEST BODY
*      EDITOR-CALL FOR OBJTXT.
**      If user cancelled issue message to screen otherwise
**      Send the email
*      IF SY-SUBRC = 0.
*        PERFORM SEND_MESSAGE.
*      ELSE.
*       message i023.
*      ENDIF.

      CLEAR OK_CODE.
    WHEN '2100'.

      IF LINE_EXISTS( LT_ALV_2100[ ES_ROW_NO-ROW_ID ] ).
        LS_ALV_2100 = LT_ALV_2100[ ES_ROW_NO-ROW_ID ].
        PERFORM READ_XENTRY_JOB_BY_ID USING IDENTIFIER.
      ENDIF.

  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_DOUBLE_CLICK
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_ROW
*&      --> E_COLUMN
*&---------------------------------------------------------------------*
FORM HANDLE_DOUBLE_CLICK  USING   E_ROW     TYPE  LVC_S_ROW
                                  E_COLUMN  TYPE  LVC_S_COL
                                  ES_ROW_NO TYPE  LVC_S_ROID.
  CASE SY-DYNNR.
    WHEN '2000'.

    WHEN '2100'.
    WHEN '3000'.
*      The event DOUBLE_CLICK provides parameters for row and column
*      of the click. Use row parameter to select a line of the
*      corresponding internal table.
*      read selected row from internal table
      IF LINE_EXISTS( LT_ALV_3000[ E_ROW-INDEX ] ).
        DATA(LS_ALV_3000) = LT_ALV_3000[ E_ROW-INDEX ].
*       Select data and call the second dynpro.

      ENDIF.

** call dialog screen and display new alv control
*      CALL SCREEN 3100 STARTING AT 10 5.
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_HOTSPOT_CLICK
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_ROW_ID
*&      --> E_COLUMN_ID
*&      --> ES_ROW_NO
*&---------------------------------------------------------------------*
FORM HANDLE_HOTSPOT_CLICK  USING  E_ROW_ID      TYPE LVC_S_ROW
                                  E_COLUMN_ID   TYPE LVC_S_COL
                                  ES_ROW_NO     TYPE LVC_S_ROID.
  CASE SY-DYNNR.
    WHEN '2000'.
      IF LINE_EXISTS( LT_ALV_2000[ ES_ROW_NO-ROW_ID ] ).
        LS_ALV_2000 = LT_ALV_2000[ ES_ROW_NO-ROW_ID ].
      ENDIF.
      CASE E_COLUMN_ID-FIELDNAME.
        WHEN 'VBELN'.

          SET PARAMETER ID '/DBE/ORDER_NUMBER' FIELD LS_ALV_2000-VBELN.
          CALL TRANSACTION '/DBE/ORDER03' AND SKIP FIRST SCREEN.

        WHEN 'KUNWE' OR 'KUNNR' OR 'KUNAG' OR 'PARTNER'.

          ASSIGN COMPONENT E_COLUMN_ID-FIELDNAME OF STRUCTURE LS_ALV_2000 TO FIELD-SYMBOL(<FIELDNAME>).
          DATA(LV_PARTNER) = |{ <FIELDNAME> ALPHA = IN  WIDTH = 10 }|.
          DATA(REQUEST) = NEW CL_BUPA_NAVIGATION_REQUEST( ).
          REQUEST->SET_PARTNER_NUMBER( CONV BU_PARTNER( LV_PARTNER ) ).                   " import your BP number here
          DATA(OPTIONS) = NEW CL_BUPA_DIALOG_JOEL_OPTIONS( ).
          OPTIONS->SET_NAVIGATION_DISABLED( ABAP_TRUE ).
          CL_BUPA_DIALOG_JOEL=>START_WITH_NAVIGATION( IV_REQUEST = REQUEST
                                                      IV_OPTIONS = OPTIONS ).
        WHEN 'PERNR'.

          SET PARAMETER ID 'PER' FIELD LS_ALV_2000-PERNR.
          CALL TRANSACTION 'PA20' AND SKIP FIRST SCREEN.

        WHEN OTHERS.
      ENDCASE.
    WHEN '2100'.
    WHEN '3000'.
    WHEN '3100'.
    WHEN '4000'.
  ENDCASE.
ENDFORM.


*&---------------------------------------------------------------------*
*& Form HANDLE_AFTER_REFRESH
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM HANDLE_AFTER_REFRESH .

ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  PREPARE_FIELD_CATALOG
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
*  -->  p1        text
*  <--  p2        text
*----------------------------------------------------------------------*
FORM PREPARE_FIELD_CATALOG CHANGING PT_FIELDCAT TYPE LVC_T_FCAT.
  REFRESH PT_FIELDCAT.

  CASE SY-DYNNR.
    WHEN '2000'.

      PERFORM GET_STRUCTURE_FIELDNAMES USING LS_ALV_2000.

      CALL FUNCTION 'LVC_FIELDCATALOG_MERGE'
        EXPORTING
          I_STRUCTURE_NAME       = '/DBE/ORDERLIST_S_RFC'
        CHANGING
          CT_FIELDCAT            = PT_FIELDCAT[]
        EXCEPTIONS
          INCONSISTENT_INTERFACE = 1
          PROGRAM_ERROR          = 2
          OTHERS                 = 3.
      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

      PT_FIELDCAT = VALUE #( BASE PT_FIELDCAT
        ( OUTPUTLEN = '25' FIELDNAME = 'SEARCH'          SCRTEXT_L = 'List XJS Jobs'   JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
*        ( OUTPUTLEN = '25' FIELDNAME = 'READ'            SCRTEXT_L = 'Search By Order' JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'DELETE'          SCRTEXT_L = 'Delete'          JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
*        ( OUTPUTLEN = '25' FIELDNAME = 'UPDATE'          SCRTEXT_L = 'Complete'        JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'SYNC'            SCRTEXT_L = 'Sync From XJS'   JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'CREATE_BY_REF'   SCRTEXT_L = 'Create By Ref'   JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'UPDATE_ORDER'    SCRTEXT_L = 'Update Order'    JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'UPDATE_CUSTOMER' SCRTEXT_L = 'Update Customer' JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'UPDATE_BAM'      SCRTEXT_L = 'Update BAM'      JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'CANCEL'          SCRTEXT_L = 'Cancel'          JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
*        ( OUTPUTLEN = '25' FIELDNAME = 'MIGRATE'         SCRTEXT_L = 'Migrate'         JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'ARCHIVE'         SCRTEXT_L = 'Archive'         JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'LINK'            SCRTEXT_L = 'Link'            JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '25' FIELDNAME = 'UNLINK'          SCRTEXT_L = 'Reject Order'    JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
      ).

      LOOP AT PT_FIELDCAT ASSIGNING FIELD-SYMBOL(<FS_FCAT>)." WHERE FIELDNAME NOT IN R_FIELDNAMES.
        IF <FS_FCAT>-FIELDNAME NOT IN R_FIELDNAMES.
          <FS_FCAT>-NO_OUT = 'X'.
        ELSE.
          CASE <FS_FCAT>-FIELDNAME.
            WHEN
                 'VBELN'.
              <FS_FCAT>-KEY     = 'X'.
              <FS_FCAT>-HOTSPOT = 'X'.
            WHEN
                 'KUNWE'   OR
                 'KUNNR'   OR
                 'KUNAG'   OR
                 'PARTNER' OR
                 'PERNR'.
              <FS_FCAT>-HOTSPOT = 'X'.
            WHEN OTHERS.
          ENDCASE.
        ENDIF.
        <FS_FCAT>-COL_OPT = 'X'.
        <FS_FCAT>-JUST    = 'C'.
      ENDLOOP.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

    WHEN '2100'.
      PT_FIELDCAT = VALUE #( BASE PT_FIELDCAT
        ( OUTPUTLEN = '10' FIELDNAME = 'READ'               SCRTEXT_L = 'Read XJS Job'               JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '20' FIELDNAME = 'XJS_ID'             SCRTEXT_L = 'XJS Identifier'             JUST = 'C' KEY = 'X' )
        ( OUTPUTLEN = '20' FIELDNAME = 'VSS_ORDER_ID'       SCRTEXT_L = 'VSS Order Number'           JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'JOB_STATE'          SCRTEXT_L = 'Job State'                  JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'ACCEPTANCE_DATE'    SCRTEXT_L = 'Acceptance Date'            JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'DELIVERY_DATE'      SCRTEXT_L = 'Delivery Date'              JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'HAS_ASRA_ZM'        SCRTEXT_L = 'Has ASRA ZM'                JUST = 'C' CHECKBOX = 'X' )
        ( OUTPUTLEN = '20' FIELDNAME = 'FIN'                SCRTEXT_L = 'Fin'                        JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'VIN'                SCRTEXT_L = 'Vin'                        JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'LICENSE_PLATE_NO'   SCRTEXT_L = 'License Plate Number'       JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'MODEL'              SCRTEXT_L = 'Model'                      JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'MODEL_TYPE'         SCRTEXT_L = 'Model Type'                 JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'VEHICLE_TYPE'       SCRTEXT_L = 'Vehicle Type'               JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'SERVICE_ADVISOR_FN' SCRTEXT_L = 'Service Advisor First Name' JUST = 'C' )
        ( OUTPUTLEN = '20' FIELDNAME = 'SERVICE_ADVISOR_LN' SCRTEXT_L = 'Service Advisor Last Name'  JUST = 'C' )
      ).
    WHEN '3000'.
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form EXCLUDE_TOOLBAL
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM EXCLUDE_TOOLBAR CHANGING PT_TOOLBAR TYPE UI_FUNCTIONS.
  REFRESH PT_TOOLBAR.
  CASE SY-DYNNR.
    WHEN '2000' OR '2100' OR '3000'.
      PT_TOOLBAR = VALUE #(
        ( CL_GUI_ALV_GRID=>MC_FC_AVERAGE )
        ( CL_GUI_ALV_GRID=>MC_FC_BACK_CLASSIC )
        ( CL_GUI_ALV_GRID=>MC_FC_CALL_ABC )
        ( CL_GUI_ALV_GRID=>MC_FC_CALL_CHAIN )
        ( CL_GUI_ALV_GRID=>MC_FC_CALL_CRBATCH )
        ( CL_GUI_ALV_GRID=>MC_FC_CALL_CRWEB )
        ( CL_GUI_ALV_GRID=>MC_FC_CALL_LINEITEMS )
        ( CL_GUI_ALV_GRID=>MC_FC_CALL_XINT )
        ( CL_GUI_ALV_GRID=>MC_FC_CALL_XXL )
        ( CL_GUI_ALV_GRID=>MC_FC_CHECK )
        ( CL_GUI_ALV_GRID=>MC_FC_EXPCRDATA )
        ( CL_GUI_ALV_GRID=>MC_FC_EXPCRDESIG )
        ( CL_GUI_ALV_GRID=>MC_FC_EXPCRTEMPL )
        ( CL_GUI_ALV_GRID=>MC_FC_EXPMDB )
        ( CL_GUI_ALV_GRID=>MC_FC_FIX_COLUMNS )
        ( CL_GUI_ALV_GRID=>MC_FC_GRAPH )
        ( CL_GUI_ALV_GRID=>MC_FC_HELP )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_APPEND_ROW )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_COPY )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_COPY_ROW )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_CUT )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_INSERT_ROW )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_MOVE_ROW )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE_NEW_ROW )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_DELETE_ROW )
        ( CL_GUI_ALV_GRID=>MC_FC_REFRESH )
        ( CL_GUI_ALV_GRID=>MC_FC_PRINT_PREV )
        ( CL_GUI_ALV_GRID=>MC_FC_SEND )
        ( CL_GUI_ALV_GRID=>MC_FC_VIEWS )
        ( CL_GUI_ALV_GRID=>MC_FC_VIEW_CRYSTAL )
        ( CL_GUI_ALV_GRID=>MC_MB_PASTE )
        ( CL_GUI_ALV_GRID=>MC_FC_LOC_UNDO )
      ).
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form PREPARE_LAYOUT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      <-- GS_LAYOUT
*&---------------------------------------------------------------------*
FORM PREPARE_LAYOUT  CHANGING PS_LAYOUT TYPE LVC_S_LAYO.
  CLEAR PS_LAYOUT.
  PS_LAYOUT = VALUE #(
*    ZEBRA      = 'X'
    SEL_MODE   = COND #( WHEN SY-DYNNR = '2100' THEN 'B' ELSE 'A' )
    BOX_FNAME  = 'SEL_FIELD'
*    COL_OPT    = 'X'
    NO_VGRIDLN = 'X'
    NO_HGRIDLN = 'X'
    CTAB_FNAME = 'CELL_COLOR'
    EXCP_FNAME = COND #( WHEN SY-DYNNR = '1000' THEN 'EXCEPTION' ELSE '' )
    EXCP_LED   = COND #( WHEN SY-DYNNR = '1000' THEN 'X'         ELSE '' )
    STYLEFNAME = 'CELLSTYLES'
  ).
ENDFORM.

*&---------------------------------------------------------------------*
*& Form PREPARE_SORT_TABLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      <-- LVC_T_SORT
*&---------------------------------------------------------------------*
FORM PREPARE_SORT_TABLE  CHANGING PT_SORT TYPE LVC_T_SORT.
  REFRESH PT_SORT.
  CASE SY-DYNNR.
    WHEN '2000'.
      PT_SORT = VALUE #(
        ( FIELDNAME = 'VBELN'           SPOS = '1' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
      ).
    WHEN '2100'.
      PT_SORT = VALUE #(
        ( FIELDNAME = 'VSS_ORDER_ID'    SPOS = '1' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
        ( FIELDNAME = 'JOB_STATE'       SPOS = '2' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
        ( FIELDNAME = 'ACCEPTANCE_DATE' SPOS = '3' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
      ).
    WHEN '3000'.
      PT_SORT = VALUE #(
      ).
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form PREPARE_FILTER_TABLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      <-- GT_FILTER
*&---------------------------------------------------------------------*
FORM PREPARE_FILTER_TABLE  CHANGING P_FILTER TYPE LVC_T_FILT.
  REFRESH P_FILTER.
  CASE SY-DYNNR.
    WHEN '2000'.
*      P_FILTER = VALUE #(
*       ( FIELDNAME = '' SIGN = 'I' OPTION = 'EQ' LOW = '' HIGH = '' )
*      ).
    WHEN '2100'.
    WHEN '3000'.
    WHEN '3100'.
    WHEN '4000'.
  ENDCASE.
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  free_objects
*&---------------------------------------------------------------------*
*       Free Objects
*----------------------------------------------------------------------*
FORM FREE_OBJECTS .
  CASE SY-DYNNR.
    WHEN '2000'.
*----------------------------------------------------------------------*
*      IF O_GRID_3000 IS NOT INITIAL.
*        O_GRID_3000->FREE( ).
*      ENDIF.
*      IF O_DOCKING_3000 IS NOT INITIAL.
*        O_DOCKING_3000->FREE( ).
*      ENDIF.
*----------------------------------------------------------------------*
      IF O_GRID_2100 IS NOT INITIAL.
        O_GRID_2100->FREE( ).
      ENDIF.
      IF O_DOCKING_2100 IS NOT INITIAL.
        O_DOCKING_2100->FREE( ).
      ENDIF.
*----------------------------------------------------------------------*
      IF O_GRID_2000 IS NOT INITIAL.
        O_GRID_2000->FREE( ).
      ENDIF.
      IF O_DOCKING_2000 IS NOT INITIAL.
        O_DOCKING_2000->FREE( ).
      ENDIF.
*----------------------------------------------------------------------*
    WHEN '2100'.
      IF O_GRID_2100 IS NOT INITIAL.
        O_GRID_2100->FREE( ).
      ENDIF.
      IF O_DOCKING_2100 IS NOT INITIAL.
        O_DOCKING_2100->FREE( ).
      ENDIF.
    WHEN '3000'.
*      IF O_GRID_3000 IS NOT INITIAL.
*        O_GRID_3000->FREE( ).
*      ENDIF.
*      IF O_DOCKING_3000 IS NOT INITIAL.
*        O_DOCKING_3000->FREE( ).
*      ENDIF.
    WHEN OTHERS.
  ENDCASE.
  CALL METHOD CL_GUI_CFW=>FLUSH.
ENDFORM.                    " free_objects

*&---------------------------------------------------------------------*
*&      Module  F4_PRODUCT_ID  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE F4_PRODUCT_ID INPUT.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Form GET_STRUCTURE_FIELDNAMES
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> LS_ALV_2000
*&---------------------------------------------------------------------*
FORM GET_STRUCTURE_FIELDNAMES  USING    STRUCTURE TYPE ANY.

  DATA: LO_STRUCT_DESCR TYPE REF TO CL_ABAP_STRUCTDESCR,
        LT_COMPONENTS   TYPE CL_ABAP_STRUCTDESCR=>COMPONENT_TABLE,
        LS_COMPONENT    TYPE CL_ABAP_STRUCTDESCR=>COMPONENT.

  REFRESH R_FIELDNAMES.

  TRY.
      " Get structure description at runtime
      LO_STRUCT_DESCR ?= CL_ABAP_TYPEDESCR=>DESCRIBE_BY_DATA( STRUCTURE ).

      IF LO_STRUCT_DESCR IS BOUND.
        LT_COMPONENTS = LO_STRUCT_DESCR->GET_COMPONENTS( ).

        LOOP AT LT_COMPONENTS INTO LS_COMPONENT.
          APPEND VALUE #( SIGN = 'I' OPTION = 'EQ' LOW = LS_COMPONENT-NAME ) TO R_FIELDNAMES.
        ENDLOOP.
      ENDIF.

    CATCH CX_SY_MOVE_CAST_ERROR INTO DATA(LX_MOVE).
      " Handle non-structure input gracefully
      MESSAGE 'Provided data is not a structure' TYPE 'E'.
  ENDTRY.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form DELETE_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM DELETE_XENTRY_JOB .

  PERFORM LIST_XENTRY_JOBS.
  IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

    CLEAR ORDER_NUMBER.
    ORDER_NUMBER = |{ LS_ALV_2000-VBELN ALPHA = OUT }|.

    LT_ALV_2100 = VALUE #(
                           FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                           WHERE ( ORDERID = ORDER_NUMBER AND
                                   (
                                     STATE   <> 'ARCHIVED' AND
                                     STATE   <> 'CANCELED'
                                   )
                                 )
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                               JOB_STATE          = CONDENSE( LINE-STATE )
                               ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                               DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                               HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                               FIN                = CONDENSE( LINE-FIN )
                               VIN                = CONDENSE( LINE-VIN )
                               LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                               MODEL              = CONDENSE( LINE-MODEL )
                               MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                               VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                               SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                               SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                             )
                         ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

      IF LINE_EXISTS( LT_ROWS[ 1 ] ).
        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
      ENDIF.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      LO_JOBS->DELETE_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = BUKRS
          SERVER           = SERVER
          IDENTIFIER       = IDENTIFIER
        IMPORTING
          RESPONSE_SUCCESS = DATA(DELETE_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(DELETE_RESPONSE_ERROR)
      ).
      IF DELETE_RESPONSE_ERROR IS NOT INITIAL.
        MESSAGE |{ DELETE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { DELETE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CANCEL_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM CANCEL_XENTRY_JOB .

  PERFORM LIST_XENTRY_JOBS.
  IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

    CLEAR ORDER_NUMBER.
    ORDER_NUMBER = |{ LS_ALV_2000-VBELN ALPHA = OUT }|.

    LT_ALV_2100 = VALUE #(
                           FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                           WHERE ( ORDERID = ORDER_NUMBER AND
                                   (
                                     STATE   <> 'ARCHIVED' AND
                                     STATE   <> 'CANCELED'
                                   )
                                 )
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                               JOB_STATE          = CONDENSE( LINE-STATE )
                               ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                               DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                               HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                               FIN                = CONDENSE( LINE-FIN )
                               VIN                = CONDENSE( LINE-VIN )
                               LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                               MODEL              = CONDENSE( LINE-MODEL )
                               MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                               VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                               SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                               SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                             )
                         ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

      IF LINE_EXISTS( LT_ROWS[ 1 ] ).
        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
      ENDIF.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      DATA(ENTRY) = SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ INDEX ].
      IF ENTRY-LOCKEDBYDMS IS INITIAL.
        CASE ENTRY-JOBTYPE.
          WHEN 'UNLINKED_JOB' OR
               'PROCESS'      OR
               'XJS4DMS'.
            LO_JOBS->CANCEL_V2_JOB_BY_ID(
              EXPORTING
                COMPANY_CODE     = BUKRS
                SERVER           = SERVER
                IDENTIFIER       = IDENTIFIER
              IMPORTING
                RESPONSE_SUCCESS = DATA(CANCEL_RESPONSE_SUCCESS)
                RESPONSE_ERROR   = DATA(CANCEL_RESPONSE_ERROR)
            ).
            IF CANCEL_RESPONSE_ERROR IS NOT INITIAL.
              IF APILOG = 'X'.
                PERFORM DISPLAY_LOG USING CANCEL_RESPONSE_ERROR.
              ELSE.
                MESSAGE |{ CANCEL_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { CANCEL_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
              ENDIF.
            ELSE.
              IF APILOG = 'X'.
                PERFORM DISPLAY_LOG USING CANCEL_RESPONSE_SUCCESS.
              ENDIF.
            ENDIF.
          WHEN 'CANCELED'.
*          The job & must not be canceled
            MESSAGE I007(ZXJS) DISPLAY LIKE 'E'.
          WHEN 'ARCHIVED'.
*          The job & must not be archived
            MESSAGE I008(ZXJS) DISPLAY LIKE 'E'.
          WHEN OTHERS.
        ENDCASE.
      ELSE.
*           The job & must not be locked
        MESSAGE I006(ZXJS) DISPLAY LIKE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form MIGRATE_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM MIGRATE_XENTRY_JOB .

  PERFORM LIST_XENTRY_JOBS.
  IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

    CLEAR ORDER_NUMBER.
    ORDER_NUMBER = |{ LS_ALV_2000-VBELN ALPHA = OUT }|.

    LT_ALV_2100 = VALUE #(
                           FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                           WHERE ( ORDERID = ORDER_NUMBER AND
                                   (
                                     STATE   <> 'ARCHIVED' AND
                                     STATE   <> 'CANCELED'
                                   )
                                 )
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                               JOB_STATE          = CONDENSE( LINE-STATE )
                               ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                               DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                               HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                               FIN                = CONDENSE( LINE-FIN )
                               VIN                = CONDENSE( LINE-VIN )
                               LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                               MODEL              = CONDENSE( LINE-MODEL )
                               MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                               VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                               SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                               SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                             )
                         ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

      IF LINE_EXISTS( LT_ROWS[ 1 ] ).
        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
      ENDIF.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ 1 ]-JOBTYPE = 'PROCESS'.
        LO_JOBS->MIGRATE_V2_JOB_BY_ID(
          EXPORTING
            COMPANY_CODE     = BUKRS
            SERVER           = SERVER
            IDENTIFIER       = IDENTIFIER
          IMPORTING
            RESPONSE_SUCCESS = DATA(MIGRATE_RESPONSE_SUCCESS)
            RESPONSE_ERROR   = DATA(MIGRATE_RESPONSE_ERROR)
        ).
        IF MIGRATE_RESPONSE_ERROR IS NOT INITIAL.
          MESSAGE |{ MIGRATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { MIGRATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
        ENDIF.
      ELSE.
*       Only PROCESS type jobs can be migrated
        MESSAGE I004(ZXJS) DISPLAY LIKE 'E'.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form ARCHIVE_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM ARCHIVE_XENTRY_JOB .

  PERFORM LIST_XENTRY_JOBS.
  IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

    CLEAR ORDER_NUMBER.
    ORDER_NUMBER = |{ LS_ALV_2000-VBELN ALPHA = OUT }|.

    LT_ALV_2100 = VALUE #(
                           FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                           WHERE ( ORDERID = ORDER_NUMBER AND
                                   (
                                     STATE   <> 'ARCHIVED' AND
                                     STATE   <> 'CANCELED'
                                   )
                                 )
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                               JOB_STATE          = CONDENSE( LINE-STATE )
                               ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                               DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                               HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                               FIN                = CONDENSE( LINE-FIN )
                               VIN                = CONDENSE( LINE-VIN )
                               LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                               MODEL              = CONDENSE( LINE-MODEL )
                               MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                               VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                               SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                               SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                             )
                         ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

      IF LINE_EXISTS( LT_ROWS[ 1 ] ).
        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
      ENDIF.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      LO_JOBS->ARCHIVE_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = BUKRS
          SERVER           = SERVER
          IDENTIFIER       = IDENTIFIER
          IT_PARAMETERS    = VALUE #(
*        The job is either archived by a DMS finish order command, or automatically after a configurable time or manually by a user of XENTRY Portal. The value is only set if the state of the job is ARCHIVED
                                      ( NAME = 'archivedBy' VALUE = 'FINISH_ORDER' )    " FINISH_ORDER, AUTOMATED, MANUALLY
*                                      ( NAME = 'archivedBy' VALUE = 'MANUALLY' )       " FINISH_ORDER, AUTOMATED, MANUALLY
                                    )
        IMPORTING
          RESPONSE_SUCCESS = DATA(ARCHIVE_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(ARCHIVE_RESPONSE_ERROR)
      ).
      IF ARCHIVE_RESPONSE_ERROR IS NOT INITIAL.
        IF APILOG = 'X'.
          PERFORM DISPLAY_LOG USING ARCHIVE_RESPONSE_ERROR.
        ELSE.
          MESSAGE |{ ARCHIVE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { ARCHIVE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
        ENDIF.
      ELSE.
        IF APILOG = 'X'.
          PERFORM DISPLAY_LOG USING ARCHIVE_RESPONSE_SUCCESS.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form LINK_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM LINK_XENTRY_JOB .

  PERFORM LIST_XENTRY_JOBS.
  IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

    LT_ALV_2100 = VALUE #( FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                           WHERE ( ORDERID IS INITIAL AND
                                   (
                                     STATE   <> 'ARCHIVED' AND
                                     STATE   <> 'CANCELED'
                                   )
                                 )
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                               JOB_STATE          = CONDENSE( LINE-STATE )
                               ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                               DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                               HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                               FIN                = CONDENSE( LINE-FIN )
                               VIN                = CONDENSE( LINE-VIN )
                               LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                               MODEL              = CONDENSE( LINE-MODEL )
                               MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                               VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                               SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                               SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                             )
                         ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

      IF LINE_EXISTS( LT_ROWS[ 1 ] ).
        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
      ENDIF.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      LO_JOBS->GET_VSS_ORDER_HEADER(
        EXPORTING
          ORDER_NUMBER       = LS_ALV_2000-VBELN     " VSS Order Number
        RECEIVING
          ORDER_REQUEST_BODY = DATA(ORDER_REQUEST_BODY)
      ).

      LO_JOBS->ORDER_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = BUKRS
          SERVER           = SERVER
          IDENTIFIER       = IDENTIFIER
          REQUEST_BODY     = VALUE #( ORDER_ID = CONDENSE( |{ LS_ALV_2000-VBELN ALPHA = OUT }| ) )
        IMPORTING
          RESPONSE_SUCCESS = DATA(ORDER_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(ORDER_RESPONSE_ERROR)
      ).
      IF ORDER_RESPONSE_SUCCESS IS NOT INITIAL.

      ELSE.
        MESSAGE |{ ORDER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { ORDER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
      ENDIF.

*      LO_JOBS->UPDATE_V2_JOB_BY_ID(
*        EXPORTING
*          COMPANY_CODE     = BUKRS
*          SERVER           = SERVER
*          IDENTIFIER       = IDENTIFIER
*          REQUEST_BODY     = VALUE #(
*                                      AUTOMATIC_TRANSFER        = 'false'
**                                      CERTIFIED_SERVICE_ADVISOR = VALUE #(
**                                                                           FIRST_NAME     = 'Adel'
**                                                                           LAST_NAME      = 'Labib'
**                                                                           IDENTIFICATION = 'D8LABIBA' )
**                                      CERTIFIED_TECHNICIAN      = VALUE #(
**                                                                           FIRST_NAME     = 'Adel'
**                                                                           LAST_NAME      = 'Labib'
**                                                                           IDENTIFICATION = 'D8LABIBA' )
*                                      CURRENCY                  = 'QAR'
*                                      DISTANCE_UNIT             = 'KM' " KM, MI, M
*                                      FIN_OR_VIN                = COND #( WHEN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ 1 ]-FINORVIN IS INITIAL THEN LS_ALV_2000-VHVIN )
*                                      GROSS_NET_INDICATOR       = 'GROSS' " GROSS, NET
*                                      JOB_DMS_ID                = |{ LS_ALV_2000-VBELN ALPHA = OUT }|
*                                      JOB_TYPE                  = 'PROCESS'  " PROCESS, XJS4DMS, UNLINKED_JOB
**                                    JOB_TYPE                  = 'XJS4DMS'
*                                      LICENSE_PLATE_NUMBER      = |{ LS_ALV_2000-LICPL ALPHA = OUT }|
*                                      ME_CONNECT_STATE          = 'NONE' " NONE, GREEN, YELLOW, RED
*                                      OFFER_PRICE_LOCKED        = 'true'
*                                      STATE                     = 'ACCEPTANCE_DATE_CONFIRMED' " ACCEPTANCE_DATE_PENDING, ACCEPTANCE_DATE_CONFIRMED, ACCEPTANCE_PREPARED, ACCEPTANCE_COMPLETED, VEHICLE_REPAIR_STARTED, VEHICLE_REPAIR_COMPLETED,
**                                                                                            VEHICLE_READY_FOR_PICKUP, ACTIVITY_COMPLETED, ARCHIVED, CANCELED
*          )
*        IMPORTING
*          RESPONSE_SUCCESS = DATA(UPDATE_RESPONSE_SUCCESS)
*          RESPONSE_ERROR   = DATA(UPDATE_RESPONSE_ERROR)
*      ).
*      IF UPDATE_RESPONSE_ERROR IS NOT INITIAL.
*        IF APILOG = 'X'.
*          PERFORM DISPLAY_LOG USING UPDATE_RESPONSE_ERROR.
*        ELSE.
*          MESSAGE |{ UPDATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { UPDATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
*        ENDIF.
*      ELSE.
*        IF APILOG = 'X'.
*          PERFORM DISPLAY_LOG USING UPDATE_RESPONSE_SUCCESS.
*        ENDIF.
*      ENDIF.

    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form UNLINK_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM UNLINK_XENTRY_JOB .

  PERFORM LIST_XENTRY_JOBS.
  IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

    CLEAR ORDER_NUMBER.
    ORDER_NUMBER = |{ LS_ALV_2000-VBELN ALPHA = OUT }|.

    LT_ALV_2100 = VALUE #(
                           FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                           WHERE ( ORDERID = ORDER_NUMBER AND
                                   (
                                     STATE   <> 'ARCHIVED' AND
                                     STATE   <> 'CANCELED'
                                   )
                                 )
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                               JOB_STATE          = CONDENSE( LINE-STATE )
                               ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                               DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                               HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                               FIN                = CONDENSE( LINE-FIN )
                               VIN                = CONDENSE( LINE-VIN )
                               LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                               MODEL              = CONDENSE( LINE-MODEL )
                               MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                               VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                               SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                               SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                             )
                         ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

      IF LINE_EXISTS( LT_ROWS[ 1 ] ).
        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
      ENDIF.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

      LO_JOBS->UNLINK_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = BUKRS
          SERVER           = SERVER
          IDENTIFIER       = IDENTIFIER
        IMPORTING
          RESPONSE_SUCCESS = DATA(UNLINK_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(UNLINK_RESPONSE_ERROR)
      ).
      IF UNLINK_RESPONSE_ERROR IS NOT INITIAL.
        IF APILOG = 'X'.
          PERFORM DISPLAY_LOG USING UNLINK_RESPONSE_ERROR.
        ELSE.
          MESSAGE |{ UNLINK_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { UNLINK_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
        ENDIF.
      ELSE.
        IF APILOG = 'X'.
          PERFORM DISPLAY_LOG USING UNLINK_RESPONSE_SUCCESS.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CREATE_BY_REF_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM CREATE_BY_REF_XENTRY_JOB .
  LO_JOBS->CREATE_V2_JOB_WITH_ENRICHMENT(
    EXPORTING
      COMPANY_CODE     = BUKRS
      SERVER           = SERVER
      REQUEST_BODY     = ZCL_XJS_JOB=>GET_REQ_BY_VSS_ORDER_REF(
                                                                ORDER_NUMBER = LS_ALV_2000-VBELN     " VSS Order Number
                                                                CREATE_FULL  = ' '                   " TRUE IF YOU WANT CREATE CC/SM TOO
                                                              )

*      REQUEST_BODY     = VALUE #(
*                                  LICENSE_PLATE_NUMBER       = |{ LS_ALV_2000-LICPL ALPHA = OUT }|
*                                  INITIATOR                  = 'DMS' " RECEPTION,OAB,OAR,EREPKO,DMS,XIW,OFFER,BP,RAPIT,ORDER,XRD,TIPSM,ECE
*                                  DISTANCE_UNIT              = 'KM'
*                                  FIN_OR_VIN                 = |{ LS_ALV_2000-VHVIN ALPHA = OUT }|
*                                  GROSS_NET_INDICATOR        = 'GROSS'
*                                  OFFER_PRICE_LOCKED         = 'true'
*                                  AUTOMATIC_TRANSFER         = 'true'
*                                  CURRENCY                   = 'QAR'
*                                  STATE                      = 'ACCEPTANCE_DATE_PENDING'
*                                  EXTERNAL_REFERENCES        = VALUE #(
*                                                                          ( )
*                                                                      )
**                                  CERTIFIED_SERVICE_ADVISOR  = ''
**                                  CERTIFIED_TECHNICIAN       = ''
**                                  CERTIFIED_TECHNICIAN_GROUP = ''
*                                  ME_CONNECT_STATE           = 'NONE'
*                                  ORDER                      = LO_JOBS->GET_VSS_ORDER_HEADER( ORDER_NUMBER = LS_ALV_2000-VBELN )
*                                  CUSTOMER                   = LO_JOBS->GET_VSS_ORDER_CUSTOMER_INFO(  CUSTOMER_NUMBER = LS_ALV_2000-PARTNER  )
*                                  BASIC_AND_MAINTENANCE_DATA = LO_JOBS->GET_VSS_ORDER_BAM( ORDER_NUMBER = LS_ALV_2000-VBELN )
*                                  VEHICLE                    = ''
*                                  CUSTOMER_CONCERNS          = ''
*                                  SERVICE_MEASURES           = ''
*      )
    IMPORTING
      RESPONSE_SUCCESS = DATA(CREATE_RESPONSE_SUCCESS)
      RESPONSE_ERROR   = DATA(CREATE_RESPONSE_ERROR)
  ).
  IF CREATE_RESPONSE_ERROR IS NOT INITIAL.
    IF APILOG = 'X'.
      PERFORM DISPLAY_LOG USING CREATE_RESPONSE_ERROR.
    ELSE.
      MESSAGE |{ CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
    ENDIF.
  ELSE.
    IF APILOG = 'X'.
      PERFORM DISPLAY_LOG USING CREATE_RESPONSE_SUCCESS.
    ENDIF.

*    PERFORM SET_VSS_ORDER_BALLOG USING CREATE_RESPONSE_SUCCESS.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form UPDATE_ORDER_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM UPDATE_ORDER_XENTRY_JOB .
  DATA ANSWER TYPE C.

  PERFORM READ_XENTRY_JOB CHANGING IDENTIFIER.
  IF IDENTIFIER IS NOT INITIAL.

    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        TITLEBAR              = 'Order Update'
        TEXT_QUESTION         = 'Update from VSS Order Header?'
        TEXT_BUTTON_1         = 'Yes'
        TEXT_BUTTON_2         = 'Reset Xentry Order Header'
        DEFAULT_BUTTON        = '1'
        DISPLAY_CANCEL_BUTTON = ''
      IMPORTING
        ANSWER                = ANSWER
      EXCEPTIONS
        TEXT_NOT_FOUND        = 1
        OTHERS                = 2.
    CASE ANSWER.
      WHEN '1'.
        LO_JOBS->GET_VSS_ORDER_HEADER(
          EXPORTING
            ORDER_NUMBER       = LS_ALV_2000-VBELN     " VSS Order Number
          RECEIVING
            ORDER_REQUEST_BODY = DATA(ORDER_REQUEST_BODY)
        ).
      WHEN '2'.
        CLEAR ORDER_REQUEST_BODY.
      WHEN OTHERS.
    ENDCASE.

    LO_JOBS->ORDER_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = BUKRS
        SERVER           = SERVER
        IDENTIFIER       = IDENTIFIER
        REQUEST_BODY     = ORDER_REQUEST_BODY
      IMPORTING
        RESPONSE_SUCCESS = DATA(ORDER_RESPONSE_SUCCESS)
        RESPONSE_ERROR   = DATA(ORDER_RESPONSE_ERROR)
    ).
    IF ORDER_RESPONSE_ERROR IS NOT INITIAL.
      IF APILOG = 'X'.
        PERFORM DISPLAY_LOG USING ORDER_RESPONSE_ERROR.
      ELSE.
        MESSAGE |{ ORDER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { ORDER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
      ENDIF.
    ELSE.
      IF APILOG = 'X'.
        PERFORM DISPLAY_LOG USING ORDER_RESPONSE_SUCCESS.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form UPDATE_CUSTOMER_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM UPDATE_CUSTOMER_XENTRY_JOB .
  DATA ANSWER TYPE C.

  PERFORM READ_XENTRY_JOB CHANGING IDENTIFIER.
  IF IDENTIFIER IS NOT INITIAL.

    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        TITLEBAR              = 'Customer Update'
        TEXT_QUESTION         = 'Update from Customer Master?'
        TEXT_BUTTON_1         = 'Yes'
        TEXT_BUTTON_2         = 'Reset Xentry Customer'
        DEFAULT_BUTTON        = '1'
        DISPLAY_CANCEL_BUTTON = ''
      IMPORTING
        ANSWER                = ANSWER
      EXCEPTIONS
        TEXT_NOT_FOUND        = 1
        OTHERS                = 2.
    CASE ANSWER.
      WHEN '1'.
        LO_JOBS->GET_VSS_ORDER_CUSTOMER_INFO(
          EXPORTING
            CUSTOMER_NUMBER = LS_ALV_2000-PARTNER     " Business Partner Number
          RECEIVING
            CUSTOMER_INFO   = DATA(CUSTOMER_REQUEST_BODY)
        ).
        IF ES_VBAK_RFC-CUST_WAITING IS NOT INITIAL.
          CUSTOMER_REQUEST_BODY-WAITING = 'true'.
        ENDIF.
      WHEN '2'.
        CLEAR CUSTOMER_REQUEST_BODY.
      WHEN OTHERS.
    ENDCASE.

*    BREAK-POINT.

    LO_JOBS->CUSTOMER_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = BUKRS
        SERVER           = SERVER
        IDENTIFIER       = IDENTIFIER
        REQUEST_BODY     = CUSTOMER_REQUEST_BODY
      IMPORTING
        RESPONSE_SUCCESS = DATA(CUSTOMER_RESPONSE_SUCCESS)
        RESPONSE_ERROR   = DATA(CUSTOMER_RESPONSE_ERROR)
    ).
    IF CUSTOMER_RESPONSE_ERROR IS NOT INITIAL.
      IF APILOG = 'X'.
        PERFORM DISPLAY_LOG USING CUSTOMER_RESPONSE_ERROR.
      ELSE.
        MESSAGE |{ CUSTOMER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { CUSTOMER_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
      ENDIF.
    ELSE.
      IF APILOG = 'X'.
        PERFORM DISPLAY_LOG USING CUSTOMER_RESPONSE_SUCCESS.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form UPDATE_BAM_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM UPDATE_BAM_XENTRY_JOB .

  DATA ANSWER TYPE C.

  PERFORM READ_XENTRY_JOB CHANGING IDENTIFIER.
  IF IDENTIFIER IS NOT INITIAL.

    CALL FUNCTION 'POPUP_TO_CONFIRM'
      EXPORTING
        TITLEBAR              = 'Order Update'
        TEXT_QUESTION         = 'Update from VSS Order Header?'
        TEXT_BUTTON_1         = 'Yes'
        TEXT_BUTTON_2         = 'Reset Xentry Order Header'
        DEFAULT_BUTTON        = '1'
        DISPLAY_CANCEL_BUTTON = ''
      IMPORTING
        ANSWER                = ANSWER
      EXCEPTIONS
        TEXT_NOT_FOUND        = 1
        OTHERS                = 2.
    CASE ANSWER.
      WHEN '1'.
        LO_JOBS->GET_VSS_ORDER_BAM(
          EXPORTING
            ORDER_NUMBER           = LS_ALV_2000-VBELN     " VSS Order Number
          RECEIVING
            ORDER_BAM_REQUEST_BODY = DATA(ORDER_BAM_REQUEST_BODY)
        ).
      WHEN '2'.
        CLEAR ORDER_BAM_REQUEST_BODY.
      WHEN OTHERS.
    ENDCASE.

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

    LO_JOBS->BASICANDMAINT_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = BUKRS
        SERVER           = SERVER
        IDENTIFIER       = IDENTIFIER
        REQUEST_BODY     = ORDER_BAM_REQUEST_BODY
      IMPORTING
        RESPONSE_SUCCESS = DATA(ORDER_BAM_RESPONSE_SUCCESS)
        RESPONSE_ERROR   = DATA(ORDER_BAM_RESPONSE_ERROR)
    ).
    IF ORDER_BAM_RESPONSE_ERROR IS NOT INITIAL.
      IF APILOG = 'X'.
        PERFORM DISPLAY_LOG USING ORDER_BAM_RESPONSE_ERROR.
      ELSE.
        MESSAGE |{ ORDER_BAM_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { ORDER_BAM_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
      ENDIF.

    ELSE.
      IF APILOG = 'X'.
        PERFORM DISPLAY_LOG USING ORDER_BAM_RESPONSE_SUCCESS.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form READ_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM READ_XENTRY_JOB CHANGING IDENTIFIER TYPE STRING .

  CLEAR: IDENTIFIER, SEARCH_JOB_RESPONSE_SUCCESS, SEARCH_JOB_RESPONSE_ERROR.

  LO_JOBS->GET_V2_JOBS(
    EXPORTING
      COMPANY_CODE     = BUKRS
      SERVER           = SERVER
      IT_PARAMETERS    = VALUE #(                 " table for name value pairs
                                  ( NAME = 'freeTextSearchParam'      VALUE = |{ LS_ALV_2000-VBELN ALPHA = OUT }| )
                                  ( NAME = 'orderBy'                  VALUE = 'ORDER_ID_DESC,ACCEPTANCE_DATE_ASC' )
      )
    IMPORTING
      RESPONSE_SUCCESS = SEARCH_JOB_RESPONSE_SUCCESS
      RESPONSE_ERROR   = SEARCH_JOB_RESPONSE_ERROR
  ).
  IF SEARCH_JOB_RESPONSE_SUCCESS IS NOT INITIAL.
    IF LINE_EXISTS( SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ 1 ] ).
      IDENTIFIER = SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ 1 ]-IDENTIFIER.
    ENDIF.

    IF OK_CODE = 'READ'.
      PERFORM DISPLAY_LOG USING SEARCH_JOB_RESPONSE_SUCCESS.
    ELSEIF OK_CODE = 'LINK'.
    ENDIF.
  ELSE.
    IF OK_CODE = 'READ'.
      PERFORM DISPLAY_LOG USING SEARCH_JOB_RESPONSE_ERROR.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form READ_XENTRY_JOB
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM LIST_XENTRY_JOBS .

  CLEAR: SEARCH_JOB_RESPONSE_SUCCESS, SEARCH_JOB_RESPONSE_ERROR.

  LO_JOBS->GET_V2_JOBS(
    EXPORTING
      COMPANY_CODE     = BUKRS
      SERVER           = SERVER
      IT_PARAMETERS    = VALUE #(                 " table for name value pairs
*                                  ( NAME = 'freeTextSearchParam'      VALUE = |{ LS_ALV_2000-VBELN ALPHA = OUT }| )
                                  ( NAME = 'limit'   VALUE = '1000' )
                                  ( NAME = 'orderBy' VALUE = 'ORDER_ID_DESC,ACCEPTANCE_DATE_ASC' )
      )
    IMPORTING
      RESPONSE_SUCCESS = SEARCH_JOB_RESPONSE_SUCCESS
      RESPONSE_ERROR   = SEARCH_JOB_RESPONSE_ERROR
  ).
  IF SEARCH_JOB_RESPONSE_SUCCESS IS NOT INITIAL.
    IF OK_CODE = 'GET_ALL_XJS_JOBS'.

      LT_ALV_2100 = VALUE #(
                             FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                               (
                                 READ               = ICON_EXECUTE_OBJECT
                                 XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                                 VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                                 JOB_STATE          = CONDENSE( LINE-STATE )
                                 ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                                 DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                                 HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                                 FIN                = CONDENSE( LINE-FIN )
                                 VIN                = CONDENSE( LINE-VIN )
                                 LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                                 MODEL              = CONDENSE( LINE-MODEL )
                                 MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                                 VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                                 SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                                 SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                               )
                           ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
      CALL SCREEN 2100 STARTING AT 10 5.
      IF OK_CODE = 'CANCEL'.
        RETURN.
      ELSE.
        CLEAR: LT_ROWS, LS_ROWS.

        CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
          IMPORTING
            ET_INDEX_ROWS = LT_ROWS.

        IF LINE_EXISTS( LT_ROWS[ 1 ] ).
          INDEX      = LT_ROWS[ 1 ]-INDEX.
          IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
        ENDIF.
      ENDIF.
    ELSEIF OK_CODE = 'SEARCH'.

*      LO_HAL_ALV_PROCESSOR = NEW #( ).
*      LO_HAL_ALV_PROCESSOR->SET_CONTAINER

      CLEAR ORDER_NUMBER.
      ORDER_NUMBER = |{ LS_ALV_2000-VBELN ALPHA = OUT }|.

      LT_ALV_2100 = VALUE #(
                             FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                             WHERE ( ORDERID = ORDER_NUMBER
*                             AND
*                                     (
*                                       STATE   <> 'ARCHIVED'
*                             AND
*                                       STATE   <> 'CANCELED'
*                                     )
                                   )
                               (
                                 READ               = ICON_EXECUTE_OBJECT
                                 XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                                 VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                                 JOB_STATE          = CONDENSE( LINE-STATE )
                                 ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                                 DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                                 HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                                 FIN                = CONDENSE( LINE-FIN )
                                 VIN                = CONDENSE( LINE-VIN )
                                 LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                                 MODEL              = CONDENSE( LINE-MODEL )
                                 MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                                 VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                                 SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                                 SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                               )
                           ).

      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.

      IF LT_ALV_2100 IS INITIAL.
*      Unable to read Job data from XENTRY Portal.Order & is not linked to a Job
        MESSAGE I009(ZXJS) WITH ORDER_NUMBER.
        RETURN.
      ENDIF.

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
      CALL SCREEN 2100 STARTING AT 10 5.
      IF OK_CODE = 'CANCEL'.
        RETURN.
      ELSE.
        CLEAR: LT_ROWS, LS_ROWS.

        CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
          IMPORTING
            ET_INDEX_ROWS = LT_ROWS.

        IF LINE_EXISTS( LT_ROWS[ 1 ] ).
          INDEX      = LT_ROWS[ 1 ]-INDEX.
          IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.

          DATA: LO_HAL_ALV  TYPE REF TO ZCL_XP_HAL_ALV_PROCESSOR,
                LR_HAL_DATA TYPE REF TO DATA.

          IF LINE_EXISTS( SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ INDEX ] ).
            FIELD-SYMBOLS: <FS_ANY> TYPE ANY.
            ASSIGN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ INDEX ] TO <FS_ANY>.
            GET REFERENCE OF <FS_ANY> INTO LR_HAL_DATA.
*            GET REFERENCE OF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ INDEX ] INTO LR_HAL_DATA.
          ENDIF.

*          BREAK-POINT.
*
*          " Create HAL ALV processor
*          CREATE OBJECT LO_HAL_ALV.
*
*          " Process HAL structure
*          LO_HAL_ALV->PROCESS_HAL_STRUCTURE(
*            IR_DATA = LR_HAL_DATA
**           IV_STRUCTURE_NAME = 'Customer Information'
*          ).
*
*          " Display the ALV
*          LO_HAL_ALV->DISPLAY( ).
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form DISPLAY_LOG
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM DISPLAY_LOG USING DATA TYPE DATA.

*     Serialize the JSON string into the matching deep datatype
  /UI2/CL_JSON=>SERIALIZE(
    EXPORTING
      DATA             = DATA                                         " Data to serialize
      PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
      COMPRESS         = ABAP_TRUE                                    " Skip empty elements
      ASSOC_ARRAYS     = ABAP_TRUE                                    " Serialize tables with unique keys as associative array
      ASSOC_ARRAYS_OPT = ABAP_TRUE                                    " Optimize rendering of name-value maps
    RECEIVING
      R_JSON           = DATA(R_JSON)                                 " JSON string
  ).

  CALL TRANSFORMATION SJSON2HTML SOURCE XML R_JSON
                                 RESULT XML DATA(HTML).

  CL_ABAP_BROWSER=>SHOW_HTML(
    HTML_STRING = CL_ABAP_CODEPAGE=>CONVERT_FROM( HTML )
    SIZE        = 'XL'
    MODAL       = ABAP_FALSE
  ).

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SYNC_FROM_XJS
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM SYNC_FROM_XJS .

  CHECK SY-UNAME = 'AHMED.NASR'.

  PERFORM LIST_XENTRY_JOBS.
  IF SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES IS NOT INITIAL.

*      LO_HAL_ALV_PROCESSOR = NEW #( ).
*      LO_HAL_ALV_PROCESSOR->SET_CONTAINER

    CLEAR ORDER_NUMBER.
    ORDER_NUMBER = |{ LS_ALV_2000-VBELN ALPHA = OUT }|.

    LT_ALV_2100 = VALUE #(
                           FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
                           WHERE ( ORDERID = ORDER_NUMBER
                           AND
                                   (
                                     STATE   <> 'ARCHIVED'
                           AND
                                     STATE   <> 'CANCELED'
                                   )
                                 )
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               VSS_ORDER_ID       = CONDENSE( LINE-ORDERID )
                               JOB_STATE          = CONDENSE( LINE-STATE )
                               ACCEPTANCE_DATE    = CONDENSE( LINE-ACCEPTANCEDATE )
                               DELIVERY_DATE      = CONDENSE( LINE-DELIVERYDATE   )
                               HAS_ASRA_ZM        = CONDENSE( LINE-CONTAINSZM )
                               FIN                = CONDENSE( LINE-FIN )
                               VIN                = CONDENSE( LINE-VIN )
                               LICENSE_PLATE_NO   = CONDENSE( LINE-LICENSEPLATENUMBER )
                               MODEL              = CONDENSE( LINE-MODEL )
                               MODEL_TYPE         = CONDENSE( LINE-MODELTYPE )
                               VEHICLE_TYPE       = CONDENSE( LINE-VEHICLETYPE )
                               SERVICE_ADVISOR_FN = CONDENSE( LINE-SERVICEADVISORFIRSTNAME )
                               SERVICE_ADVISOR_LN = CONDENSE( LINE-SERVICEADVISORLASTNAME )

                             )
                         ).

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

      IF LINE_EXISTS( LT_ROWS[ 1 ] ).
        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.

        DATA(ENTRY) = SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES[ INDEX ].


        LO_JOBS->GET_V2_JOB_BY_ID(
          EXPORTING
            COMPANY_CODE     = BUKRS
            SERVER           = SERVER
            IDENTIFIER       = IDENTIFIER
*           IT_PARAMETERS    = VALUE #(                 " table for name value pairs
**                                  ( NAME = 'freeTextSearchParam'      VALUE = |{ LS_ALV_2000-VBELN ALPHA = OUT }| )
*                                  ( NAME = 'limit'   VALUE = '1000' )
*                                  ( NAME = 'orderBy' VALUE = 'ORDER_ID_DESC,ACCEPTANCE_DATE_ASC' )
*      )
          IMPORTING
            RESPONSE_SUCCESS = DATA(READ_BYID_JOB_RESPONSE_SUCCESS)
            RESPONSE_ERROR   = DATA(READ_BYID_JOB_RESPONSE_ERROR)
        ).
        IF READ_BYID_JOB_RESPONSE_SUCCESS IS NOT INITIAL.

*  *************************************************************************
*        Instatiate the Order Inteface.
*       -> local declaration
          DATA: LO_ORDER          TYPE REF TO /DBE/CL_ORDER,
                LS_DIALOG_CONTROL TYPE  /DBE/OE_DIALOG_CONTROL,
                LT_RETURN         TYPE BAPIRET2_T.

          LS_DIALOG_CONTROL-ACTVT  = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE.
          LS_DIALOG_CONTROL-DIALOG = ABAP_FALSE.
          CALL FUNCTION '/DBE/OE_MAIN_GET'
            EXPORTING
              IV_VBELN          = CONV /DBE/VBELN_VA( |{ ENTRY-ORDERID ALPHA = IN WIDTH = 10 }| )
              IS_DIALOG_CONTROL = LS_DIALOG_CONTROL
            IMPORTING
              EO_ORDER          = LO_ORDER
            TABLES
              ET_RETURN         = LT_RETURN
            EXCEPTIONS
              INTERNAL_ERROR    = 1
              NOTHING_SELECTED  = 2
              ACTION_ERROR      = 3
              OTHERS            = 4.
          IF SY-SUBRC <> 0.
            LT_RETURN = LO_ORDER->BAL_EXPORT( ).
            RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
          ENDIF.
*  *************************************************************************
          IF SY-UNAME = 'AHMED.NASR'.
            BREAK-POINT.
          ENDIF.
*  *************************************************************************
*         COMPARE ETAGS TO DECIDE IF THERE WILL BE A CHANGE
*         YET TO BE IMPLMENTED
*  *************************************************************************



*  *************************************************************************
*                 SAVE ORDER
*  *************************************************************************
          TRY.
              CALL METHOD /DBE/CL_ORDER_ENGINE=>RUN
                EXPORTING
                  IV_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_SAVE
                  IO_ORD_OBJECT = LO_ORDER.

            CATCH /DBE/CX_OE_NOTHING_SELECTED /DBE/CX_OE_USER_ABORT /DBE/CX_OE_EVENT_DENIED /DBE/CX_OE_ACTION_ERROR /DBE/CX_OE_INTERNAL_ERROR.
              LT_RETURN = LO_ORDER->BAL_EXPORT( ).
              RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
          ENDTRY.
*  *************************************************************************
        ENDIF.

      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form READ_XENTRY_JOB_BY_ID
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> IDENTIFIER
*&---------------------------------------------------------------------*
FORM READ_XENTRY_JOB_BY_ID USING IDENTIFIER TYPE STRING .

  LO_JOBS->GET_V2_JOB_BY_ID(
    EXPORTING
      COMPANY_CODE     = BUKRS
      SERVER           = SERVER
      IDENTIFIER       = IDENTIFIER
*     IT_PARAMETERS    = VALUE #(                 " table for name value pairs
*                                  ( NAME = 'freeTextSearchParam'      VALUE = |{ LS_ALV_2000-VBELN ALPHA = OUT }| )
*                                  ( NAME = 'limit'   VALUE = '1000' )
*                                  ( NAME = 'orderBy' VALUE = 'ORDER_ID_DESC,ACCEPTANCE_DATE_ASC' )
*      )
    IMPORTING
      RESPONSE_SUCCESS = DATA(READ_BYID_JOB_RESPONSE_SUCCESS)
      RESPONSE_ERROR   = DATA(READ_BYID_JOB_RESPONSE_ERROR)
  ).
  IF READ_BYID_JOB_RESPONSE_SUCCESS IS NOT INITIAL.
    PERFORM DISPLAY_LOG USING READ_BYID_JOB_RESPONSE_SUCCESS.
  ELSE.
    PERFORM DISPLAY_LOG USING READ_BYID_JOB_RESPONSE_ERROR.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_VSS_ORDER_BALLOG
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> CREATE_RESPONSE_SUCCESS
*&---------------------------------------------------------------------*
FORM SET_VSS_ORDER_BALLOG  USING DATA TYPE DATA.

  DATA: VBELN TYPE /DBE/VBAK_DB-VBELN,
        WERKS TYPE /DBE/VBAK_DB-WERKS.


  PERFORM FIND_FIELDS USING DATA CHANGING VBELN WERKS.
  IF SY-UNAME = 'AHMED.NASR'.
    BREAK-POINT.
  ENDIF.

  IF VBELN IS NOT INITIAL AND WERKS IS NOT INITIAL.
    " Create log object
    DATA(LO_LOG) = CL_BALI_LOG=>CREATE( ).

    " Create and set header
    DATA(LO_HEADER) = CL_BALI_HEADER_SETTER=>CREATE( OBJECT      = '/DBE/'
                                                     SUBOBJECT   = 'ORDER'
                                                     EXTERNAL_ID = |{ VBELN }{ WERKS }|
    )->SET_EXPIRY( EXPIRY_DATE       = CONV D( CL_ABAP_CONTEXT_INFO=>GET_SYSTEM_DATE( ) + 7 )
                   KEEP_UNTIL_EXPIRY = ABAP_TRUE ).
    LO_LOG->SET_HEADER( LO_HEADER ).

*     Serialize the JSON string into the matching deep datatype
    /UI2/CL_JSON=>SERIALIZE(
      EXPORTING
        DATA             = DATA                                         " Data to serialize
        PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
        COMPRESS         = ABAP_TRUE                                    " Skip empty elements
        ASSOC_ARRAYS     = ABAP_TRUE                                    " Serialize tables with unique keys as associative array
        ASSOC_ARRAYS_OPT = ABAP_TRUE                                    " Optimize rendering of name-value maps
      RECEIVING
        R_JSON           = DATA(R_JSON)                                 " JSON string
    ).

*    CALL TRANSFORMATION SJSON2HTML SOURCE XML R_JSON
*                                   RESULT XML DATA(HTML).

*    " Free text
*    DATA(LO_FREE) = CL_BALI_FREE_TEXT_SETTER=>CREATE( SEVERITY = IF_BALI_CONSTANTS=>C_SEVERITY_WARNING
*                                                      TEXT     = R_JSON ).
*    LO_LOG->ADD_ITEM( LO_FREE ).
*
*    " Save logs
*    CL_BALI_LOG_DB=>GET_INSTANCE( )->SAVE_LOG( LO_LOG ).
*
*    " Get the handle
*    RD_RESULT = LO_LOG->GET_HANDLE( ).

  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form FIND_FIELDS
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> DATA
*&---------------------------------------------------------------------*
FORM FIND_FIELDS  USING DATA TYPE DATA
                  CHANGING VBELN TYPE /DBE/VBAK_DB-VBELN
                           WERKS TYPE /DBE/VBAK_DB-WERKS.

  DATA: LO_TYPEDESCR   TYPE REF TO CL_ABAP_TYPEDESCR,
        LO_STRUCTDESCR TYPE REF TO CL_ABAP_STRUCTDESCR,
        LO_TABLEDESCR  TYPE REF TO CL_ABAP_TABLEDESCR.

  FIELD-SYMBOLS: <FS_ANY>       TYPE ANY,
                 <FS_COMPONENT> TYPE ANY,
                 <FS_LINE>      TYPE ANY.

  ASSIGN DATA->* TO FIELD-SYMBOL(<FS_DATA>).
  IF SY-SUBRC <> 0.
    RETURN.
  ENDIF.

  LO_TYPEDESCR = CL_ABAP_TYPEDESCR=>DESCRIBE_BY_DATA( <FS_ANY> ).
  CASE LO_TYPEDESCR->TYPE_KIND.
    WHEN CL_ABAP_TYPEDESCR=>KIND_STRUCT.

      LO_STRUCTDESCR ?= LO_TYPEDESCR.
      LOOP AT LO_STRUCTDESCR->COMPONENTS INTO DATA(LS_COMPONENT).
        ASSIGN COMPONENT LS_COMPONENT-NAME OF STRUCTURE <FS_ANY> TO <FS_COMPONENT>.
        IF SY-SUBRC <> 0.
          CONTINUE.
        ENDIF.

        " Check if this component is VBELN or WERKS
        IF LS_COMPONENT-NAME = 'VBELN' OR LS_COMPONENT-NAME = 'WERKS'.
*          WRITE: / 'Found field', LS_COMPONENT-NAME, 'with value', <FS_COMPONENT>.
          VBELN = COND #( WHEN LS_COMPONENT-NAME = 'VBELN' THEN <FS_COMPONENT> ).
          WERKS = COND #( WHEN LS_COMPONENT-NAME = 'WERKS' THEN <FS_COMPONENT> ).
          CONTINUE.
        ELSE.
          " If it's deeper, recurse
          DATA(LO_SUBDESCR) = CL_ABAP_TYPEDESCR=>DESCRIBE_BY_DATA( <FS_COMPONENT> ).
          CASE LO_SUBDESCR->TYPE_KIND.
            WHEN CL_ABAP_TYPEDESCR=>KIND_STRUCT OR CL_ABAP_TYPEDESCR=>TYPEKIND_TABLE.
              " Create data ref for next recursion
              DATA: LR_SUBREF TYPE REF TO DATA.
              CREATE DATA LR_SUBREF LIKE <FS_COMPONENT>.
              ASSIGN LR_SUBREF->* TO <FS_COMPONENT>.
              PERFORM FIND_FIELDS USING LR_SUBREF CHANGING VBELN WERKS.
*              LCL_DYNAMIC_TRAVERSAL=>FIND_FIELDS( LR_SUBREF ).
          ENDCASE.
        ENDIF.
      ENDLOOP.

    WHEN CL_ABAP_TYPEDESCR=>TYPEKIND_TABLE.
      LO_TABLEDESCR ?= LO_TYPEDESCR.
      LOOP AT <FS_ANY> ASSIGNING <FS_LINE>.
        DATA(LO_LINEDESCR) = LO_TABLEDESCR->GET_TABLE_LINE_TYPE( ).
        CASE LO_LINEDESCR->TYPE_KIND.
          WHEN CL_ABAP_TYPEDESCR=>KIND_STRUCT OR CL_ABAP_TYPEDESCR=>TYPEKIND_TABLE.
            DATA: LR_LINEREF TYPE REF TO DATA.
            CREATE DATA LR_LINEREF LIKE <FS_LINE>.
            ASSIGN LR_LINEREF->* TO <FS_LINE>.
            PERFORM FIND_FIELDS USING LR_LINEREF CHANGING VBELN WERKS.
        ENDCASE.
      ENDLOOP.
  ENDCASE.

ENDFORM.
