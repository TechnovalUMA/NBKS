*&---------------------------------------------------------------------*
*& Module STATUS_2100 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE STATUS_2100 OUTPUT.
  SET PF-STATUS 'STATUS_2100'.
  SET TITLEBAR  'TITLE_2100' WITH IV_TITLE1 IV_TITLE2 IV_TITLE3 IV_TITLE4.

  IF O_POPUP_2100 IS INITIAL.
    O_POPUP_2100 = NEW CL_GUI_CUSTOM_CONTAINER( CONTAINER_NAME = 'POPUP_C_2100' ).
  ENDIF.

  IF O_GRID_2100 IS INITIAL.
    O_GRID_2100 = NEW #( I_PARENT      = O_POPUP_2100 ).
    O_LOG_2100  = NEW #( I_CONTAINER   = O_POPUP_2100
                         I_CALLING_ALV = O_GRID_2100
                       ).
  ENDIF.

*   USE SET_READY_FOR_INPUT TO ALLOW EDITING INITIALLY.
*   (state "editable and ready for input").
  O_GRID_2100->SET_READY_FOR_INPUT(
    I_READY_FOR_INPUT = SWITCH #( OK_CODE WHEN 'SAVE' OR 'UPDATE' THEN 1 ELSE 0 )
  ).

  T_FIELDCAT_2100 = VALUE #(
*        ( OUTPUTLEN = '10' FIELDNAME = 'READ'               SCRTEXT_L = 'Read XJS Job'               JUST = 'C' STYLE = CL_GUI_ALV_GRID=>MC_STYLE_BUTTON )
        ( OUTPUTLEN = '20' FIELDNAME = 'XJS_ID'             SCRTEXT_L = 'XJS Identifier'             JUST = 'C' KEY = 'X' )
        ( OUTPUTLEN = '20' FIELDNAME = 'JOB_TYPE'           SCRTEXT_L = 'Job Type'                   JUST = 'C' )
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

  T_SORT_2100 = VALUE #(
        ( FIELDNAME = 'VSS_ORDER_ID'    SPOS = '1' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
        ( FIELDNAME = 'JOB_TYPE'        SPOS = '2' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
        ( FIELDNAME = 'JOB_STATE'       SPOS = '3' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
        ( FIELDNAME = 'ACCEPTANCE_DATE' SPOS = '4' SUBTOT = ' ' UP = 'X' GROUP = 'UL' EXPA = ' ' )
      ).

*  T_FILT_2100 = VALUE #(
*       ( FIELDNAME = '' SIGN = 'I' OPTION = 'EQ' LOW = '' HIGH = '' )
*      ).

  IF SY-UCOMM = 'XJS_JOB_LINK'
  OR SY-UCOMM = 'ORD_SAVE'
  OR SY-UCOMM = '&ONT'
  OR SY-UCOMM = 'CHANGE'.
   DELETE T_FIELDCAT_2100 WHERE FIELDNAME = 'VSS_ORDER_ID'.
   DELETE T_SORT_2100     WHERE FIELDNAME = 'VSS_ORDER_ID'.
  ENDIF.


  O_GRID_2100->SET_TABLE_FOR_FIRST_DISPLAY(
    EXPORTING
      I_BUFFER_ACTIVE               = 'X'
      IS_VARIANT                    = VALUE #( REPORT = SY-REPID )
      I_SAVE                        = 'A'
      I_DEFAULT                     = 'X'
      IS_LAYOUT                     = VALUE #(
*                                               ZEBRA      = 'X'
                                               SEL_MODE   = COND #( WHEN SY-DYNNR = '2100' THEN 'D' ELSE 'A' )
*                                               SEL_MODE   = COND #( WHEN SY-DYNNR = '2100' THEN 'B' ELSE 'A' )
                                               BOX_FNAME  = 'SEL_FIELD'
*                                               COL_OPT    = 'X'
                                               NO_VGRIDLN = 'X'
                                               NO_HGRIDLN = 'X'
                                               CTAB_FNAME = 'CELL_COLOR'
                                               EXCP_FNAME = COND #( WHEN SY-DYNNR = '1000' THEN 'EXCEPTION' ELSE '' )
                                               EXCP_LED   = COND #( WHEN SY-DYNNR = '1000' THEN 'X'         ELSE '' )
                                               STYLEFNAME = 'CELLSTYLES'
                                             )
*     IT_TOOLBAR_EXCLUDING          = T_TOOLBAR_2100
    CHANGING
      IT_OUTTAB                     = LT_ALV_2100
      IT_FIELDCATALOG               = T_FIELDCAT_2100
      IT_SORT                       = T_SORT_2100
      IT_FILTER                     = T_FILT_2100
    EXCEPTIONS
      INVALID_PARAMETER_COMBINATION = 1
      PROGRAM_ERROR                 = 2
      TOO_MANY_LINES                = 3
      OTHERS                        = 4 ).
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
      WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

*  DATA GR_EVENT_HANDLER TYPE REF TO LCL_EVENT_HANDLER.
*--Creating an instance for the event handler
  IF R_EVENT_HANDLER IS INITIAL.
    R_EVENT_HANDLER = NEW #( ).
  ENDIF.

**--Registering handler methods to handle ALV Grid events
  SET HANDLER R_EVENT_HANDLER->HANDLE_TOOLBAR               FOR O_GRID_2100.
  SET HANDLER R_EVENT_HANDLER->HANDLE_USER_COMMAND          FOR O_GRID_2100.
  SET HANDLER R_EVENT_HANDLER->HANDLE_DATA_CHANGED          FOR O_GRID_2100.

*  SET HANDLER R_EVENT_HANDLER->HANDLE_DATA_CHANGED_FINISHED FOR O_GRID_2100.
  SET HANDLER R_EVENT_HANDLER->HANDLE_BUTTON_CLICK          FOR O_GRID_2100.
*  SET HANDLER R_EVENT_HANDLER->HANDLE_DOUBLE_CLICK          FOR O_GRID_2100.
*  SET HANDLER R_EVENT_HANDLER->HANDLE_HOTSPOT_CLICK         FOR O_GRID_2100.
*  SET HANDLER R_EVENT_HANDLER->HANDLE_F4_HELP               FOR O_GRID_2100.
*  SET HANDLER R_EVENT_HANDLER->HANDLE_AFTER_REFRESH         FOR O_GRID_2100.
*
** Call method 'set_toolbar_interactive' to raise event TOOLBAR.
  O_GRID_2100->SET_TOOLBAR_INTERACTIVE( ).
*  O_GRID_2100->REGISTER_EDIT_EVENT( I_EVENT_ID = CL_GUI_ALV_GRID=>MC_EVT_MODIFIED ).
  CL_GUI_CONTROL=>SET_FOCUS( EXPORTING CONTROL = O_GRID_2100 ).

ENDMODULE.
*----------------------------------------------------------------------*
***INCLUDE LZXJS_ORDER_UIO01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_9001 OUTPUT
*&---------------------------------------------------------------------*
*&  Order Header Detail Screen
*&---------------------------------------------------------------------*
MODULE STATUS_9001 OUTPUT.

**--> move data from order class to screen fields
  /DBE/VBAK_COM = GO_ORDER->MS_VBAK_COM.

  LOOP AT SCREEN.
    CASE SCREEN-NAME.
      WHEN 'XJS_JOB_VIEW_ONLINE'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 0 ELSE 1 ).
*      WHEN 'XJS_JOB_LINK'.
*        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
*                                      SY-TCODE = '/DBE/ORDER02'   OR
*                                      SY-TCODE = '/DBE/ORDER05' ) AND
*                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 1 ELSE 0 ).
      WHEN 'XJS_JOB_UNLINK'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 0 ELSE 1 ).
      WHEN 'XJS_JOB_ARCHIVE'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 0 ELSE 1 ).
      WHEN 'XJS_JOB_CANCEL'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 0 ELSE 1 ).
      WHEN 'XJS_JOB_DELETE'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 0 ELSE 1 ).
      WHEN 'XJS_JOB_MAN_CRT'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 1 ELSE 0 ).
      WHEN 'XJS_JOB_MAN_SYNC'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL THEN 0 ELSE 1 ).
      WHEN OTHERS.
    ENDCASE.
    MODIFY SCREEN.
  ENDLOOP.

ENDMODULE.

*&---------------------------------------------------------------------*
*& Module STATUS_9003 OUTPUT
*&---------------------------------------------------------------------*
*& Job Detail Screen
*&---------------------------------------------------------------------*
MODULE STATUS_9002 OUTPUT.

  LOOP AT SCREEN.
    IF SCREEN-NAME = '/DBE/JOB_COM-ZZ_CC_TYPE' AND ( SY-TCODE = '/DBE/ORDER01' OR SY-TCODE = '/DBE/ORDER02' ).
      SCREEN-INPUT = 1. " Allow input
    ELSE.
      SCREEN-INPUT = 0. " Display only
    ENDIF.
    MODIFY SCREEN.
  ENDLOOP.

*   Fill Job Details or clear the ui structure /DBE/job_com
*   USER HAS ADDED A JOB DURING SESSION RUNTIME
  IF GO_ORDER->MT_JOB_DETAIL IS NOT INITIAL.
    READ TABLE GO_ORDER->MT_JOB_DETAIL INTO /DBE/JOB_COM INDEX 1.
    READ TABLE GO_ORDER->MT_JOB_COM WITH KEY JOBNR = /DBE/JOB_COM-JOBNR TRANSPORTING NO FIELDS.
    IF SY-SUBRC <> 0.
      GV_JOBNEW = 'X'.
    ELSE.
      CLEAR GV_JOBNEW.
    ENDIF.
    REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
    APPEND /DBE/JOB_COM TO GO_ORDER_UI->MT_JOB_DETAIL.
    IF /DBE/JOB_COM-JOBNR = '000000'.
      CLEAR: /DBE/JOB_COM, CC_TYPE_DESC, SM_TYPE_DESC.
    ENDIF.
  ELSE.
   " USER HAS SELECTED ONE OF THE EXISTING JOBS
    IF LINE_EXISTS( GO_ORDER_UI->MT_JOB_DETAIL[ SLCTD_EXT = GC_XFLAG ] ) AND /DBE/JOB_COM-JOBNR <> '000000'.
      IF PREVIOUSLY_SELECTED_JOBNR <> GO_ORDER_UI->MT_JOB_DETAIL[ SLCTD_EXT = GC_XFLAG ]-JOBNR.
        CLEAR:
              /DBE/JOB_COM-ZZ_CC_IDENTIFIER,    /DBE/JOB_COM-ZZ_CC_ETAG,        /DBE/JOB_COM-ZZ_CC_TYPE, /DBE/JOB_COM-ZZ_CC_ORIGIN,
              /DBE/JOB_COM-ZZ_TERMINATION_DATE, /DBE/JOB_COM-ZZ_RETENTION_TIME, CC_TYPE_DESC, SM_TYPE_DESC,
              /DBE/JOB_COM-ZZ_SM_SELECTED,      /DBE/JOB_COM-ZZ_SM_TYPE, /DBE/JOB_COM-ZZ_SM_STATE,
              /DBE/JOB_COM-ZZ_SP_SELECTED,      /DBE/JOB_COM-ZZ_SP_PARENT_JOB.
      ENDIF.

      /DBE/JOB_COM_TMP = CORRESPONDING #( GO_ORDER_UI->MT_JOB_DETAIL[ SLCTD_EXT = GC_XFLAG ] ).
      IF /DBE/JOB_COM-ZZ_CC_IDENTIFIER    IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_CC_ETAG          IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_CC_TYPE          IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_CC_ORIGIN        IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_TERMINATION_DATE IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_RETENTION_TIME   IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_SM_SELECTED      IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_SM_TYPE          IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_SP_SELECTED      IS NOT INITIAL OR
         /DBE/JOB_COM-ZZ_SP_PARENT_JOB    IS NOT INITIAL.
        /DBE/JOB_COM_TMP = VALUE #( BASE /DBE/JOB_COM_TMP
                                         ZZ_CC_IDENTIFIER    = /DBE/JOB_COM-ZZ_CC_IDENTIFIER
                                         ZZ_CC_ETAG          = /DBE/JOB_COM-ZZ_CC_ETAG
                                         ZZ_CC_TYPE          = /DBE/JOB_COM-ZZ_CC_TYPE
                                         ZZ_CC_ORIGIN        = /DBE/JOB_COM-ZZ_CC_ORIGIN
                                         ZZ_TERMINATION_DATE = /DBE/JOB_COM-ZZ_TERMINATION_DATE
                                         ZZ_RETENTION_TIME   = /DBE/JOB_COM-ZZ_RETENTION_TIME
                                         ZZ_SM_SELECTED      = /DBE/JOB_COM-ZZ_SM_SELECTED
                                         ZZ_SM_TYPE          = /DBE/JOB_COM-ZZ_SM_TYPE
                                         ZZ_SM_STATE         = /DBE/JOB_COM-ZZ_SM_STATE
         ).
      ENDIF.

      /DBE/JOB_COM              = /DBE/JOB_COM_TMP.
      PREVIOUSLY_SELECTED_JOBNR = /DBE/JOB_COM-JOBNR.
      CLEAR GV_JOBNEW.
      REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
      APPEND /DBE/JOB_COM TO GO_ORDER_UI->MT_JOB_DETAIL.

      IF /DBE/JOB_COM-ZZ_SM_SELECTED = ABAP_TRUE.
        LOOP AT SCREEN.
          IF SCREEN-NAME = '/DBE/JOB_COM-ZZ_CC_TYPE'.
           SCREEN-INPUT = 0.
           MODIFY SCREEN..
          ENDIF.
        ENDLOOP.
      ENDIF.

    ELSE.
      GV_JOBNEW = 'X'.
      REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
      CLEAR: /DBE/JOB_COM, CC_TYPE_DESC.
    ENDIF.
  ENDIF.

  IF /DBE/JOB_COM-ZZ_CC_TYPE IS INITIAL.
    CLEAR CC_TYPE_DESC.
  ELSE.
    VALUE_KEY = |{ /DBE/JOB_COM-ZZ_CC_TYPE ALPHA = IN WIDTH = 4 }|.
    IF VALUE_KEY IS NOT INITIAL.
      SELECT SINGLE
        FROM DD07T
      FIELDS DDTEXT
       WHERE
             DOMNAME    = 'ZXJS_DO_CC_TYPE'
         AND DDLANGUAGE = 'E'
         AND AS4LOCAL   = 'A'
         AND VALPOS     = @VALUE_KEY
        INTO @CC_TYPE_DESC.
    ELSE.
      CLEAR CC_TYPE_DESC.
    ENDIF.
  ENDIF.

  IF /DBE/JOB_COM-ZZ_SM_TYPE IS INITIAL.
    CLEAR SM_TYPE_DESC.
  ELSE.
    VALUE_KEY = |{ /DBE/JOB_COM-ZZ_SM_TYPE ALPHA = IN WIDTH = 4 }|.
    IF VALUE_KEY IS NOT INITIAL.
      SELECT SINGLE
        FROM DD07T
      FIELDS DDTEXT
       WHERE
             DOMNAME    = 'ZXJS_DO_SM_TYPE'
         AND DDLANGUAGE = 'E'
         AND AS4LOCAL   = 'A'
         AND VALPOS     = @VALUE_KEY
        INTO @SM_TYPE_DESC.
    ELSE.
      CLEAR SM_TYPE_DESC.
    ENDIF.
  ENDIF.


ENDMODULE.

*&---------------------------------------------------------------------*
*& Module STATUS_9003 OUTPUT
*&---------------------------------------------------------------------*
*& Item Detail Screen
*&---------------------------------------------------------------------*
MODULE STATUS_9003 OUTPUT.

*   Fill Item Details or clear the ui structure /DBE/task_com
*   USER HAS ADDED A JOB DURING SESSION RUNTIME
  IF GO_ORDER->MT_ITEM_DETAIL IS NOT INITIAL.
    READ TABLE GO_ORDER->MT_ITEM_DETAIL INTO /DBE/VBAP_COM INDEX 1.
    READ TABLE GO_ORDER->MT_ITEM_DETAIL WITH KEY TASKNR = /DBE/VBAP_COM-TASKNR TRANSPORTING NO FIELDS.
    IF SY-SUBRC <> 0.
      GV_ITEMNEW = 'X'.
    ELSE.
      CLEAR GV_ITEMNEW.
    ENDIF.
    REFRESH GO_ORDER_UI->MT_ITEM_DETAIL.
    APPEND /DBE/VBAP_COM TO GO_ORDER_UI->MT_ITEM_DETAIL.
    IF /DBE/VBAP_COM-TASKNR = '000000'.
      CLEAR: /DBE/VBAP_COM.
    ENDIF.
  ELSE.
*    USER HAS SELECTED ONE OF THE EXISTING JOBS
    IF LINE_EXISTS( GO_ORDER_UI->MT_ITEM_DETAIL[ SLCTD_EXT = GC_XFLAG ] ).
      IF PREVIOUSLY_SELECTED_TASKNR <> GO_ORDER_UI->MT_ITEM_DETAIL[ SLCTD_EXT = GC_XFLAG ]-TASKNR.
        CLEAR:
              /DBE/VBAP_COM-ZZ_CC_IDENTIFIER, /DBE/VBAP_COM-ZZ_ITEM_IDENTIFIER, /DBE/VBAP_COM-ZZ_ITEM_ETAG,
              /DBE/VBAP_COM-ZZ_ITEM_ORIGIN,   /DBE/VBAP_COM-ZZ_ITEM_DMS_ORIGIN, /DBE/VBAP_COM-ZZ_ITEM_IS_CRITICAL.
      ENDIF.

      /DBE/VBAP_COM_TMP = CORRESPONDING #( GO_ORDER_UI->MT_ITEM_DETAIL[ SLCTD_EXT = GC_XFLAG ] ).

      IF /DBE/VBAP_COM-ZZ_CC_IDENTIFIER    IS NOT INITIAL OR
         /DBE/VBAP_COM-ZZ_ITEM_IDENTIFIER  IS NOT INITIAL OR
         /DBE/VBAP_COM-ZZ_ITEM_ETAG        IS NOT INITIAL OR
         /DBE/VBAP_COM-ZZ_ITEM_ORIGIN      IS NOT INITIAL OR
         /DBE/VBAP_COM-ZZ_ITEM_DMS_ORIGIN  IS NOT INITIAL OR
         /DBE/VBAP_COM-ZZ_ITEM_IS_CRITICAL IS NOT INITIAL.

        /DBE/VBAP_COM_TMP = VALUE #( BASE /DBE/VBAP_COM_TMP
                                     ZZ_CC_IDENTIFIER    = /DBE/VBAP_COM-ZZ_CC_IDENTIFIER
                                     ZZ_ITEM_IDENTIFIER  = /DBE/VBAP_COM-ZZ_ITEM_IDENTIFIER
                                     ZZ_ITEM_ETAG        = /DBE/VBAP_COM-ZZ_ITEM_ETAG
                                     ZZ_ITEM_ORIGIN      = /DBE/VBAP_COM-ZZ_ITEM_ORIGIN
                                     ZZ_ITEM_DMS_ORIGIN  = /DBE/VBAP_COM-ZZ_ITEM_DMS_ORIGIN
                                     ZZ_ITEM_IS_CRITICAL = /DBE/VBAP_COM-ZZ_ITEM_IS_CRITICAL
         ).
      ENDIF.

      /DBE/VBAP_COM              = /DBE/VBAP_COM_TMP.
      PREVIOUSLY_SELECTED_TASKNR = /DBE/VBAP_COM-TASKNR.
      REFRESH GO_ORDER_UI->MT_ITEM_DETAIL.
      APPEND /DBE/VBAP_COM TO GO_ORDER_UI->MT_ITEM_DETAIL.
    ELSE.
      REFRESH GO_ORDER_UI->MT_ITEM_DETAIL.
      CLEAR: /DBE/VBAP_COM.
    ENDIF.
  ENDIF.

ENDMODULE.

*&---------------------------------------------------------------------*
*& Module READDATA_9001 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE READDATA_9001 OUTPUT.
  PERFORM READDATA_9001.
ENDMODULE.

*&---------------------------------------------------------------------*
*& Module SET_EMPL_NAME_9001 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE SET_EMPL_NAME_9001 OUTPUT.
  PERFORM SET_EMPL_NAME_9001.
ENDMODULE.

*&---------------------------------------------------------------------*
*& Module SET_JOB_TYPE_DESCR_9001 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE SET_JOB_TYPE_DESCR_9001 OUTPUT.
* Set job type description
  PERFORM SET_JOB_TYPE_DESCR_9001.
ENDMODULE.

*&---------------------------------------------------------------------*
*& Module SET_JOB_REJECT_DESCR_9001 OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE SET_JOB_REJECT_DESCR_9001 OUTPUT.
* Set DW description
  PERFORM SET_JOB_REJECT_DESCR_9001.
ENDMODULE.
