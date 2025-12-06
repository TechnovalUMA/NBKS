*&---------------------------------------------------------------------*
*& Form GET_DATA
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM GET_DATA .

  SELECT
    FROM ZXP_API_LOG
  FIELDS
         CASE SUBSTRING( STATUS_CODE, 1, 1 )
          WHEN '2' THEN 3
          WHEN '4' THEN 2
          WHEN '5' THEN 1
         END AS EXCEPTION,
         COMPANY_CODE,
         SERVER,
         LOG_ID,
         LOG_LEVEL,
         LOG_DATE,
         LOG_TIME,
         HTTP_METHOD,
         SERVICE_NAME,
         REQUEST_URI,
         REQUEST_HEADERS,
         REQUEST_PARAMETERS,
         REQUEST_BODY,
         RESPONSE_BODY,
         STATUS_CODE,
         LOG_TIMESTAMP,
         CREATED_BY

   WHERE COMPANY_CODE EQ @BUKRS
     AND SERVER       EQ @SERVER
     AND LOG_ID       IN @LOGID
     AND STATUS_CODE  IN @STATUS
     AND LOG_DATE     IN @LOG_DATE
     AND LOG_TIME     IN @LOG_TIME
ORDER BY LOG_ID
    INTO CORRESPONDING FIELDS OF TABLE @LT_ALV.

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

  PERFORM GET_DATA.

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

*   Append a separator to normal toolbar
*  APPEND VALUE #( BUTN_TYPE = 3 ) TO E_OBJECT->MT_TOOLBAR.
*   Append an icon to show booking table
  APPEND VALUE #( FUNCTION  = CL_GUI_ALV_GRID=>MC_FC_REFRESH
                  ICON      = ICON_REFRESH
                  QUICKINFO = 'Refresh Log'
                  TEXT      = 'Refresh'
                  DISABLED  = ABAP_FALSE
                  ) TO E_OBJECT->MT_TOOLBAR.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form HANDLE_USER_COMMAND
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> E_UCOMM
*&---------------------------------------------------------------------*
FORM HANDLE_USER_COMMAND  USING   E_UCOMM LIKE SY-UCOMM.
* In event handler method for event USER_COMMAND: Query your
* function codes defined in step 2 and react accordingly.
  CASE E_UCOMM.
    WHEN 'ZUPDATE'.
      O_GRID->GET_SELECTED_ROWS( IMPORTING ET_INDEX_ROWS = LT_ROWS ).
      IF LT_ROWS IS NOT INITIAL.
        LOOP AT LT_ROWS INTO DATA(LS_ROWS).

          CLEAR INDEX.

          INDEX = LS_ROWS-INDEX.
          IF LINE_EXISTS( LT_ALV[ INDEX ] ).
            LS_ALV = LT_ALV[ INDEX ].
          ENDIF.

*          PERFORM POPULATE_POPUP_DATA.
*
*          CALL SCREEN 0100 STARTING AT 1 1.
*          IF POPUP_OK_CODE = 'CANCEL'.
*            RETURN.
*          ENDIF.
        ENDLOOP.
      ENDIF.
    WHEN CL_GUI_ALV_GRID=>MC_FC_REFRESH.
      PERFORM GET_DATA.
    WHEN OTHERS.
  ENDCASE.

*  IF LOG->IS_EMPTY( ) = ABAP_FALSE.
*    LOG->DISPLAY_AS_POPUP( ).
*  ENDIF.

  CALL METHOD CL_GUI_CFW=>FLUSH.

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
  PT_FIELDCAT[] = VALUE #(
    ( OUTPUTLEN = '10' FIELDNAME = 'EXCEPTION'          SCRTEXT_L = 'Status'             JUST = 'L' COL_OPT = ' ' )
    ( OUTPUTLEN = '10' FIELDNAME = 'COMPANY_CODE'       SCRTEXT_L = 'Company Code'       JUST = 'L' COL_OPT = ' ' REF_TABLE = 'ZXP_API_LOG' REF_FIELD = 'BUKRS'  KEY = 'X' )
    ( OUTPUTLEN = '10' FIELDNAME = 'SERVER'             SCRTEXT_L = 'Server'             JUST = 'L' COL_OPT = ' ' REF_TABLE = 'ZXP_API_LOG' REF_FIELD = 'SERVER' KEY = 'X' )
    ( OUTPUTLEN = '10' FIELDNAME = 'APPLICATION_TYPE'   SCRTEXT_L = 'Application Type'   JUST = 'L' COL_OPT = ' ' KEY = 'X'  )
    ( OUTPUTLEN = '10' FIELDNAME = 'LOG_ID'             SCRTEXT_L = 'Log ID'             JUST = 'L' COL_OPT = ' ' EDIT_MASK = '==ALPHA' KEY = 'X'  )
    ( OUTPUTLEN = '8'  FIELDNAME = 'STATUS_CODE'        SCRTEXT_L = 'Status Code'        JUST = 'L' COL_OPT = ' ' )
    ( OUTPUTLEN = '30' FIELDNAME = 'LOG_TIMESTAMP'      SCRTEXT_L = 'Log Time Stamp'     JUST = 'L' COL_OPT = 'X' DATATYPE = 'TIMESTAMP' )
    ( OUTPUTLEN = '10' FIELDNAME = 'CREATED_BY'         SCRTEXT_L = 'Created By'         JUST = 'L' COL_OPT = ' ' REF_TABLE = 'USR02' REF_FIELD = 'BNAME' )
    ( OUTPUTLEN = '10' FIELDNAME = 'LOG_DATE'           SCRTEXT_L = 'Log Date'           JUST = 'L' COL_OPT = ' ' DATATYPE = 'DATS' )
    ( OUTPUTLEN = '10' FIELDNAME = 'LOG_TIME'           SCRTEXT_L = 'Log Time'           JUST = 'L' COL_OPT = ' ' DATATYPE = 'TIMS' )
    ( OUTPUTLEN = '6'  FIELDNAME = 'LOG_LEVEL'          SCRTEXT_L = 'Log Level'          JUST = 'L' COL_OPT = ' ' )
    ( OUTPUTLEN = '6'  FIELDNAME = 'HTTP_METHOD'        SCRTEXT_L = 'HTTP Method'        JUST = 'L' COL_OPT = ' ' REF_TABLE = 'ZXP_API_LOG' REF_FIELD = 'HTTP_METHOD' )
    ( OUTPUTLEN = '32' FIELDNAME = 'SERVICE_NAME'       SCRTEXT_L = 'Service Name'       JUST = 'L' COL_OPT = ' ' )
    ( OUTPUTLEN = '25' FIELDNAME = 'REQUEST_URI'        SCRTEXT_L = 'Request URI'        JUST = 'L' COL_OPT = ' ' )
    ( OUTPUTLEN = '15' FIELDNAME = 'REQUEST_HEADERS'    SCRTEXT_L = 'Request Headers'    JUST = 'L' COL_OPT = ' ' )
    ( OUTPUTLEN = '15' FIELDNAME = 'REQUEST_PARAMETERS' SCRTEXT_L = 'Request Parameters' JUST = 'L' COL_OPT = ' ' )
    ( OUTPUTLEN = '30' FIELDNAME = 'REQUEST_BODY'       SCRTEXT_L = 'Request Body'       JUST = 'L' COL_OPT = 'X' DATATYPE = 'STRING' )
    ( OUTPUTLEN = '30' FIELDNAME = 'RESPONSE_BODY'      SCRTEXT_L = 'Response Body'      JUST = 'L' COL_OPT = 'X' DATATYPE = 'STRING' )

  ).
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
*  like this u need to do for remaining attributes .,
*  due to formatting problem here i am placing
*  only the remaining attributes
*  GT_TOOLBAR = VALUE #(
*  PT_TOOLBAR = VALUE #(
**    ( CL_GUI_ALV_GRID=>MC_FC_AVERAGE )
**    ( CL_GUI_ALV_GRID=>MC_FC_BACK_CLASSIC )
**    ( CL_GUI_ALV_GRID=>MC_FC_CALL_ABC )
**    ( CL_GUI_ALV_GRID=>MC_FC_CALL_CHAIN )
**    ( CL_GUI_ALV_GRID=>MC_FC_CALL_CRBATCH )
**    ( CL_GUI_ALV_GRID=>MC_FC_CALL_CRWEB )
**    ( CL_GUI_ALV_GRID=>MC_FC_CALL_LINEITEMS )
**    ( CL_GUI_ALV_GRID=>MC_FC_CALL_XINT )
**    ( CL_GUI_ALV_GRID=>MC_FC_CALL_XXL )
**    ( CL_GUI_ALV_GRID=>MC_FC_CHECK )
**    ( CL_GUI_ALV_GRID=>MC_FC_EXPCRDATA )
**    ( CL_GUI_ALV_GRID=>MC_FC_EXPCRDESIG )
**    ( CL_GUI_ALV_GRID=>MC_FC_EXPCRTEMPL )
**    ( CL_GUI_ALV_GRID=>MC_FC_EXPMDB )
**    ( CL_GUI_ALV_GRID=>MC_FC_FIX_COLUMNS )
**    ( CL_GUI_ALV_GRID=>MC_FC_GRAPH )
**    ( CL_GUI_ALV_GRID=>MC_FC_HELP )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_APPEND_ROW )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_COPY )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_COPY_ROW )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_CUT )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_INSERT_ROW )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_MOVE_ROW )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE )
**    ( CL_GUI_ALV_GRID=>MC_FC_LOC_PASTE_NEW_ROW )
**    ( CL_GUI_ALV_GRID=>MC_FC_PRINT_PREV )
**    ( CL_GUI_ALV_GRID=>MC_FC_SEND )
**    ( CL_GUI_ALV_GRID=>MC_FC_VIEWS )
**    ( CL_GUI_ALV_GRID=>MC_FC_VIEW_CRYSTAL )
**    ( CL_GUI_ALV_GRID=>MC_MB_PASTE )
*  ).

ENDFORM.

*&---------------------------------------------------------------------*
*& Form PREPARE_LAYOUT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      <-- GS_LAYOUT
*&---------------------------------------------------------------------*
FORM PREPARE_LAYOUT  CHANGING PS_LAYOUT TYPE LVC_S_LAYO.
  PS_LAYOUT = VALUE #(
    ZEBRA      = 'X'
    SEL_MODE   = 'A'
    BOX_FNAME  = 'SEL_FIELD'
    NO_VGRIDLN = 'X'
    NO_HGRIDLN = 'X'
    CTAB_FNAME = 'CELL_COLOR'
    STYLEFNAME = 'CELL_STYLES'
    EXCP_FNAME = 'EXCEPTION'
    EXCP_LED   = 'X'
    NO_MERGING = ''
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
  PT_SORT = VALUE #(
    ( FIELDNAME = 'LOG_ID'   SPOS = '1' SUBTOT = ' ' UP = '' DOWN = 'X' GROUP = 'UL' )
    ( FIELDNAME = 'LOG_DATE' SPOS = '2' SUBTOT = ' ' UP = '' DOWN = 'X' GROUP = 'UL' )
    ( FIELDNAME = 'LOG_TIME' SPOS = '3' SUBTOT = ' ' UP = '' DOWN = 'X' GROUP = 'UL' )
  ).
ENDFORM.

*&---------------------------------------------------------------------*
*& Form PREPARE_FILTER_TABLE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      <-- GT_FILTER
*&---------------------------------------------------------------------*
FORM PREPARE_FILTER_TABLE  CHANGING P_FILTER TYPE LVC_T_FILT.
*  P_FILTER = VALUE #(
*   ( FIELDNAME = '' SIGN = 'I' OPTION = 'EQ' LOW = '' HIGH = '' )
*  ).
ENDFORM.

*&---------------------------------------------------------------------*
*&      Form  free_objects
*&---------------------------------------------------------------------*
*       Free Objects
*----------------------------------------------------------------------*
FORM FREE_OBJECTS .
  IF O_GRID IS NOT INITIAL.
    CALL METHOD O_GRID->FREE
      EXCEPTIONS
        CNTL_ERROR        = 1
        CNTL_SYSTEM_ERROR = 2
        OTHERS            = 3.
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
      WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
  ENDIF.
*--------------------------------------------------------------------*
  IF O_DOCKING IS NOT INITIAL.
    CALL METHOD O_DOCKING->FREE
      EXCEPTIONS
        CNTL_ERROR        = 1
        CNTL_SYSTEM_ERROR = 2
        OTHERS            = 3.
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
      WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
  ENDIF.
  CALL METHOD CL_GUI_CFW=>FLUSH.
ENDFORM.                    " free_objects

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
  CHECK
        E_COLUMN = 'REQUEST_URI'         OR
        E_COLUMN = 'REQUEST_HEADERS'     OR
        E_COLUMN = 'REQUEST_PARAMETERS'  OR
        E_COLUMN = 'REQUEST_BODY'        OR
        E_COLUMN = 'RESPONSE_BODY'.

  DATA: LV_CELL_STRING TYPE STRING.

**   The event DOUBLE_CLICK provides parameters for row and column
**   of the click. Use row parameter to select a line of the
**   corresponding internal table.
**   read selected row from internal table gt_sflight
  IF LINE_EXISTS( LT_ALV[ E_ROW-INDEX ] ).
    LS_ALV = LT_ALV[ E_ROW-INDEX ].
    ASSIGN COMPONENT E_COLUMN-FIELDNAME OF STRUCTURE LS_ALV TO FIELD-SYMBOL(<FS_CELL_VALUE>).
    IF <FS_CELL_VALUE> IS NOT INITIAL.
      LV_CELL_STRING = <FS_CELL_VALUE>.
      IF /UI5/CL_JSON_UTIL=>IS_WELLFORMED( IV_JSON = LV_CELL_STRING ).
        CALL TRANSFORMATION SJSON2HTML SOURCE XML LV_CELL_STRING
                                       RESULT XML DATA(HTML).
        CL_ABAP_BROWSER=>SHOW_HTML( HTML_STRING = CL_ABAP_CODEPAGE=>CONVERT_FROM( SOURCE = HTML ) ).
      ELSE.
        CL_ABAP_BROWSER=>SHOW_HTML( HTML_STRING = LV_CELL_STRING ).
      ENDIF.
    ELSE.
      CASE E_COLUMN.
        WHEN 'REQUEST_URI'.
          MESSAGE 'Request URI is empty' TYPE 'I'.
        WHEN 'REQUEST_HEADERS'.
          MESSAGE 'Request Headers are empty' TYPE 'I'.
        WHEN 'RESPONSE_PARAMETERS'.
          MESSAGE 'Request Parameters are empty' TYPE 'I'.
        WHEN 'REQUEST_BODY'.
          MESSAGE 'Request Body is empty' TYPE 'I'.
        WHEN 'RESPONSE_BODY'.
          MESSAGE 'Response Body is empty' TYPE 'I'.
        WHEN OTHERS.
      ENDCASE.
    ENDIF.
  ENDIF.

ENDFORM.
