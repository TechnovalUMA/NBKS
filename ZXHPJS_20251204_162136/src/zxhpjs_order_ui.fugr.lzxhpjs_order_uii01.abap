*----------------------------------------------------------------------*
***INCLUDE LZXHPJS_ORDER_UII01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9001  INPUT
*&---------------------------------------------------------------------*
*       Order Header Detail screen
*----------------------------------------------------------------------*
MODULE USER_COMMAND_9001 INPUT.

*  PERFORM INITIALIZE_XJS.
*  LO_XHPJS_JOB = ZCL_XHPJS_JOB=>GET_INSTANCE( ).

  CHECK SY-TCODE(10) = '/DBE/ORDER'.

  IF ( GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).
    LV_CHALLOWED = 'X'.
  ELSE.
    CLEAR LV_CHALLOWED.
  ENDIF.

  IF SY-UCOMM = 'XHPJS_JOB_VIEW_WEB'.
    CALL FUNCTION 'ZXHPJS_DISPLAY_JOB_IN_BROWSER'
      EXPORTING
        IO_ORDER_NUMBER = GO_ORDER->MS_VBAK_DB-VBELN
        IO_ORDER        = GO_ORDER.
  ENDIF.

  IF LV_CHALLOWED = 'X'.

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

    CASE SY-UCOMM.
      WHEN 'XHPJS_JOB_MAN_CRT'.

        CALL FUNCTION 'ZXHPJS_CREATE_JOB'
          EXPORTING
            IO_ORDER                   = GO_ORDER
          IMPORTING
            RESPONSE_SUCCESS           = CREATE_RESPONSE_SUCCESS
            RESPONSE_ERROR             = CREATE_RESPONSE_ERROR
          EXCEPTIONS
            SYSTEM_MAPPING_NOT_FOUND   = 1
            NO_LINE_SELECTED           = 2
            ORDER_NOT_SELECTED         = 3
            VIN_OR_LICENSE_PLATE_EMPTY = 4
            OTHERS                     = 5.
        IF SY-SUBRC = 4.
*         Implement suitable error handling here
          MESSAGE |Failed to create a corresponding Xentry Job for { GO_ORDER->MS_VBAK_COM-VBELN ALPHA = OUT }| TYPE 'W' DISPLAY LIKE 'S'.
          RETURN.
        ENDIF.

        SET CURSOR FIELD SY-UCOMM.
*      WHEN 'XHPJS_JOB_MAN_SYNC'.
*        CALL FUNCTION 'ZXHPJS_SYNC_JOB'
*          EXPORTING
*            IO_ORDER                 = GO_ORDER
*          IMPORTING
*            RESPONSE_SUCCESS         = GETBYID_RESPONSE_SUCCESS
*            RESPONSE_ERROR           = GETBYID_RESPONSE_ERROR
*          EXCEPTIONS
*            SYSTEM_MAPPING_NOT_FOUND = 1
*            NO_LINE_SELECTED         = 2
*            OTHERS                   = 3.
*        IF SY-SUBRC <> 0.
**          IMPLEMENT SUITABLE ERROR HANDLING HERE
*        ENDIF.
*        SET CURSOR FIELD SY-UCOMM.

      WHEN 'XHPJS_JOB_DELETE'.

        CALL FUNCTION 'ZXHPJS_DELETE_JOB'
          EXPORTING
            IO_ORDER_NUMBER          = GO_ORDER->MS_VBAK_DB-VBELN
            IO_ORDER                 = GO_ORDER
          IMPORTING
            RESPONSE_SUCCESS         = DELETE_RESPONSE_SUCCESS
            RESPONSE_ERROR           = DELETE_RESPONSE_ERROR
          EXCEPTIONS
            SYSTEM_MAPPING_NOT_FOUND = 1
            NO_LINE_SELECTED         = 2
            OTHERS                   = 3.
        IF SY-SUBRC <> 0.
*     Implement suitable error handling here
        ENDIF.

        SET CURSOR FIELD SY-UCOMM.
      WHEN OTHERS.
    ENDCASE.
  ELSE.

  ENDIF.

ENDMODULE.

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9002  INPUT
*&---------------------------------------------------------------------*
*       Job Detail Screen
*----------------------------------------------------------------------*
MODULE USER_COMMAND_9002 INPUT.

  IF ( GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).
    LV_CHALLOWED = 'X'.
  ELSE.
    CLEAR LV_CHALLOWED.
  ENDIF.

  IF SY-UCOMM = GC_ENTE_FC.
    GET CURSOR FIELD LV_CURSOR.
    IF LV_CURSOR(12) = '/DBE/JOB_COM'.
      IF /DBE/JOB_COM-JOBNR CO GC_SPCHAR.
        IF LV_CHALLOWED IS NOT INITIAL.
          REFRESH GO_ORDER->MT_JOB_DETAIL.
          APPEND /DBE/JOB_COM TO GO_ORDER->MT_JOB_DETAIL.
          CL_GUI_CFW=>SET_NEW_OK_CODE( NEW_CODE = GC_ENTE_FC ).

          CASE GV_JOBNEW.
            WHEN 'X'.
              GO_ORDER->MS_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_NEW.
            WHEN ''.
              GO_ORDER->MS_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_CHANGE.
              GO_ORDER->JOB_CHANGE( ).
          ENDCASE.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDIF.

ENDMODULE.

*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9003  INPUT
*&---------------------------------------------------------------------*
*       Item Detail Screen
*----------------------------------------------------------------------*
MODULE USER_COMMAND_9003 INPUT.

  IF ( GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).
    LV_CHALLOWED = 'X'.
  ELSE.
    CLEAR LV_CHALLOWED.
  ENDIF.

  CASE SY-UCOMM.
    WHEN GC_ENTE_FC.
*      GET CURSOR FIELD LV_CURSOR.
*      IF LV_CURSOR(12) = '/DBE/VBAP_COM'.
*        IF /DBE/VBAP_COM-TASKNR CO GC_SPCHAR.
*          IF LV_CHALLOWED IS NOT INITIAL.
*            REFRESH GO_ORDER->MT_ITEM_DETAIL.
*            APPEND /DBE/VBAP_COM TO GO_ORDER->MT_ITEM_DETAIL.
*            CL_GUI_CFW=>SET_NEW_OK_CODE( NEW_CODE = GC_ENTE_FC ).
*            CASE GV_ITEMNEW.
*              WHEN 'X'.
*                GO_ORDER->MS_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW.
*              WHEN ''.
*                GO_ORDER->MS_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE.
*                GO_ORDER->ITEM_CHANGE( ).
*            ENDCASE.
*          ENDIF.
*        ENDIF.
*      ENDIF.
    WHEN 'ITEM_DELETE'.
*      READ TABLE GO_ORDER->MT_VBAP_COM WITH KEY SLCTD_EXT = 'X' TRANSPORTING NO FIELDS.
*      IF SY-SUBRC = 0 AND SY-TABIX IS NOT INITIAL.
**        IF SY-UNAME = 'AHMED.NASR'.
**          BREAK-POINT.
**        ENDIF.
*        PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_DELETE ABAP_FALSE.
*      ENDIF.
    WHEN 'ITEM_PICK'.
      IF LINE_EXISTS( GO_ORDER->MT_VBAP_COM[ SLCTD_EXT = 'X' ] ).
        /DBE/VBAP_COM = GO_ORDER->MT_VBAP_COM[ SLCTD_EXT = 'X' ].
      ENDIF.
    WHEN OTHERS.
  ENDCASE.

ENDMODULE.
*&---------------------------------------------------------------------*
*& Module M_RESTORE_SCREEN_CURSOR OUTPUT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
MODULE M_RESTORE_SCREEN_CURSOR INPUT.
  GO_ORDER_UI->CHECK_SCREEN_CURSOR( IV_REPID = SY-REPID IV_DYNNR = SY-DYNNR ).
ENDMODULE.
