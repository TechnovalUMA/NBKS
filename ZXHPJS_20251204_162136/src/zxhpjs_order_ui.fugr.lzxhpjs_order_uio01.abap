*----------------------------------------------------------------------*
***INCLUDE LZXHPJS_ORDER_UIO01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Module STATUS_9001 OUTPUT
*&---------------------------------------------------------------------*
*&  Order Header Detail Screen
*&---------------------------------------------------------------------*
MODULE STATUS_9001 OUTPUT.

**--> move data from order class to screen fields
  /DBE/VBAK_COM = GO_ORDER->MS_VBAK_COM.

*  IF SY-UNAME = 'AHMED.NASR'.
*    BREAK-POINT.
*  ENDIF.

  LOOP AT SCREEN.
    CASE SCREEN-NAME.
      WHEN 'XHPJS_JOB_VIEW_ONLINE'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_ID IS INITIAL THEN 0 ELSE 1 ).
      WHEN 'XHPJS_JOB_DELETE'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_ID IS INITIAL THEN 0 ELSE 1 ).
      WHEN 'XHPJS_JOB_MAN_CRT'.
        SCREEN-INPUT = COND #( WHEN ( SY-TCODE = '/DBE/ORDER01'   OR
                                      SY-TCODE = '/DBE/ORDER02'   OR
                                      SY-TCODE = '/DBE/ORDER05' ) AND
                                      /DBE/VBAK_COM-ZZ_JOB_ID IS INITIAL THEN 1 ELSE 0 ).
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
      CLEAR: /DBE/JOB_COM, CC_TYPE_DESC.
    ENDIF.
  ELSE.
*    USER HAS SELECTED ONE OF THE EXISTING JOBS
    IF LINE_EXISTS( GO_ORDER_UI->MT_JOB_DETAIL[ SLCTD_EXT = GC_XFLAG ] ) AND /DBE/JOB_COM-JOBNR <> '000000'.
      IF PREVIOUSLY_SELECTED_JOBNR <> GO_ORDER_UI->MT_JOB_DETAIL[ SLCTD_EXT = GC_XFLAG ]-JOBNR.
        CLEAR:
              /DBE/JOB_COM-ZZ_CC_IDENTIFIER, /DBE/JOB_COM-ZZ_CC_ETAG, /DBE/JOB_COM-ZZ_CC_TYPE, /DBE/JOB_COM-ZZ_CC_ORIGIN,
              /DBE/JOB_COM-ZZ_SM_SELECTED, /DBE/JOB_COM-ZZ_TERMINATION_DATE, /DBE/JOB_COM-ZZ_RETENTION_TIME, CC_TYPE_DESC.
      ENDIF.

      /DBE/JOB_COM_TMP          = CORRESPONDING #( GO_ORDER_UI->MT_JOB_DETAIL[ SLCTD_EXT = GC_XFLAG ] ).
      /DBE/JOB_COM              = /DBE/JOB_COM_TMP.
      PREVIOUSLY_SELECTED_JOBNR = /DBE/JOB_COM-JOBNR.
      CLEAR GV_JOBNEW.
      REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
      APPEND /DBE/JOB_COM TO GO_ORDER_UI->MT_JOB_DETAIL.
    ELSE.
      GV_JOBNEW = 'X'.
      REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
      CLEAR: /DBE/JOB_COM, CC_TYPE_DESC.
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

      /DBE/VBAP_COM_TMP          = CORRESPONDING #( GO_ORDER_UI->MT_ITEM_DETAIL[ SLCTD_EXT = GC_XFLAG ] ).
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
