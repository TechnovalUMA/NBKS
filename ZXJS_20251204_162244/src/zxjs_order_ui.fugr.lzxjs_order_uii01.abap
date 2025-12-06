*&---------------------------------------------------------------------*
*&      Module  EXIT_COMMAND_2100  INPUT
*&---------------------------------------------------------------------*
*       text
*----------------------------------------------------------------------*
MODULE EXIT_COMMAND_2100 INPUT.
  CASE OK_CODE.
    WHEN 'ENTER'.
*      IF LINES ARE MODIFIED THEN AT SAVE LATER ON SCREEN 3000
      IF LINE_EXISTS( LT_ALV_2100[ MODIFIED = 'X' ] ).
*        DATA(XJS_IDENTIFIER) = LT_ALV_2100[ MODIFIED = 'X' ]-XJS_IDENTIFIER.
*        ASSIGN LT_ALV_2100[ XJS_IDENTIFIER = XJS_IDENTIFIER ] TO <LS_ALV_2100>.
        <LS_ALV_2100>-MODIFIED = 'X'.
      ENDIF.
      LEAVE TO SCREEN 0.
    WHEN 'CANCEL'.
      LEAVE TO SCREEN 0.
    WHEN OTHERS.
  ENDCASE.
ENDMODULE.
*----------------------------------------------------------------------*
***INCLUDE LZXJS_ORDER_UII01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*&      Module  USER_COMMAND_9001  INPUT
*&---------------------------------------------------------------------*
*       Order Header Detail screen
*----------------------------------------------------------------------*
MODULE USER_COMMAND_9001 INPUT.

*  PERFORM INITIALIZE_XJS.
*  LO_XJS_JOB = ZCL_XJS_JOB=>GET_INSTANCE( ).

  CHECK SY-TCODE(10) = '/DBE/ORDER'.

  IF ( GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE
    OR GO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).
    LV_CHALLOWED = 'X'.
  ELSE.
    CLEAR LV_CHALLOWED.
  ENDIF.

  IF SY-UCOMM = 'XJS_JOB_VIEW_WEB'.

    CALL FUNCTION 'ZXJS_DISPLAY_JOB_IN_BROWSER'
      EXPORTING
        IO_ORDER_NUMBER = GO_ORDER->MS_VBAK_DB-VBELN
        IO_ORDER        = GO_ORDER.

  ENDIF.

  IF LV_CHALLOWED = 'X'.

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

    CASE SY-UCOMM.
      WHEN 'XJS_JOB_MAN_CRT'.

        CALL FUNCTION 'ZXJS_CREATE_JOB'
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
      WHEN 'XJS_JOB_MAN_SYNC'.

*        CALL FUNCTION 'ZXJS_SYNC_JOB'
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

*--> check if the item is relevant ORDER GET AGAIN
        TRY.
            CALL METHOD /DBE/CL_ORDER_ENGINE=>REQUEST
              EXPORTING
                IV_EVENT      = 'ORD_GET'
                IO_ORD_OBJECT = GO_ORDER.

          CATCH /DBE/CX_OE_EVENT_DENIED.              "event denied

          CATCH /DBE/CX_OE_INTERNAL_ERROR .          "internal error
          CATCH /DBE/CX_OE_EVENT_ALLOWED .           "event allowed
            "do nothing
*--> call Event ORD_GET
            CALL FUNCTION '/DBE/OE_MAIN_CONTROL'
              EXPORTING
                IV_EVENT         = 'ORD_GET'
                IO_ORDER         = GO_ORDER
              EXCEPTIONS
                INTERNAL_ERROR   = 1
                NOTHING_SELECTED = 2
                ACTION_ERROR     = 3
                OTHERS           = 4.
        ENDTRY.

      WHEN 'XJS_JOB_LINK'.

        CALL FUNCTION 'ZXJS_LINK_JOB'
          EXPORTING
            IO_ORDER_NUMBER          = GO_ORDER->MS_VBAK_DB-VBELN
            IO_ORDER                 = GO_ORDER
          IMPORTING
            RESPONSE_SUCCESS         = LINK_RESPONSE_SUCCESS
            RESPONSE_ERROR           = LINK_RESPONSE_ERROR
          EXCEPTIONS
            SYSTEM_MAPPING_NOT_FOUND = 1
            NO_LINE_SELECTED         = 2
            OTHERS                   = 3.
        IF SY-SUBRC <> 0.
*          IMPLEMENT SUITABLE ERROR HANDLING HERE
        ENDIF.

*     Should Initiate Synchronization with this linked job
        SET CURSOR FIELD SY-UCOMM.
      WHEN 'XJS_JOB_UNLINK'.

        CALL FUNCTION 'ZXJS_UNLINK_JOB'
          EXPORTING
            IO_ORDER_NUMBER          = GO_ORDER->MS_VBAK_DB-VBELN
            IO_ORDER_IDENTIFIER      = CONV STRING( GO_ORDER->MS_VBAK_DB-ZZ_JOB_IDENTIFIER )
            IO_ORDER                 = GO_ORDER
          IMPORTING
            RESPONSE_SUCCESS         = UNLINK_RESPONSE_SUCCESS
            RESPONSE_ERROR           = UNLINK_RESPONSE_ERROR
          EXCEPTIONS
            SYSTEM_MAPPING_NOT_FOUND = 1
            NO_LINE_SELECTED         = 2
            OTHERS                   = 3.
        IF SY-SUBRC <> 0.
*     Implement suitable error handling here
        ENDIF.

*     Should Initiate clearing xentry data from VSS Order (Header, Job, Items)
        PERFORM CLEAR_XENTRY_DATA_FROM_ORDER USING GO_ORDER.

*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.
        SET CURSOR FIELD SY-UCOMM.
      WHEN 'XJS_JOB_ARCHIVE'.

        CALL FUNCTION 'ZXJS_ARCHIVE_JOB'
          EXPORTING
            IO_ORDER_NUMBER          = GO_ORDER->MS_VBAK_DB-VBELN
            IO_ORDER_IDENTIFIER      = CONV STRING( GO_ORDER->MS_VBAK_DB-ZZ_JOB_IDENTIFIER )
            IO_ORDER                 = GO_ORDER
          IMPORTING
            RESPONSE_SUCCESS         = ARCHIVE_RESPONSE_SUCCESS
            RESPONSE_ERROR           = ARCHIVE_RESPONSE_ERROR
          EXCEPTIONS
            SYSTEM_MAPPING_NOT_FOUND = 1
            NO_LINE_SELECTED         = 2
            OTHERS                   = 3.
        IF SY-SUBRC <> 0.
*     Implement suitable error handling here
        ENDIF.

*     Should Initiate Synchronization with updated Etag for the Identifier
        SET CURSOR FIELD SY-UCOMM.
      WHEN 'XJS_JOB_CANCEL'.

        CALL FUNCTION 'ZXJS_CANCEL_JOB'
          EXPORTING
            IO_ORDER_NUMBER          = GO_ORDER->MS_VBAK_DB-VBELN
            IO_ORDER_IDENTIFIER      = CONV STRING( GO_ORDER->MS_VBAK_DB-ZZ_JOB_IDENTIFIER )
            IO_ORDER                 = GO_ORDER
          IMPORTING
            RESPONSE_SUCCESS         = CANCEL_RESPONSE_SUCCESS
            RESPONSE_ERROR           = CANCEL_RESPONSE_ERROR
          EXCEPTIONS
            SYSTEM_MAPPING_NOT_FOUND = 1
            NO_LINE_SELECTED         = 2
            OTHERS                   = 3.
        IF SY-SUBRC <> 0.
*     Implement suitable error handling here
        ENDIF.

*     Should Initiate Synchronization with updated Etag for the Identifier
        SET CURSOR FIELD SY-UCOMM.
      WHEN 'XJS_JOB_DELETE'.

        CALL FUNCTION 'ZXJS_DELETE_JOB'
          EXPORTING
            IO_ORDER_NUMBER          = GO_ORDER->MS_VBAK_DB-VBELN
            IO_ORDER_IDENTIFIER      = CONV STRING( GO_ORDER->MS_VBAK_DB-ZZ_JOB_IDENTIFIER )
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

*     Should Initiate clearing xentry data from VSS Order (Header, Job, Items)
*        PERFORM CLEAR_XENTRY_DATA_FROM_ORDER USING GO_ORDER.
        SET CURSOR FIELD SY-UCOMM.
      WHEN OTHERS.
    ENDCASE.
*    GO_ORDER->MS_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE.
*    GO_ORDER->HEADER_CHANGE( ).

*    CALL FUNCTION 'ZXJS_SYNC_JOB'
*      EXPORTING
*        IO_ORDER                 = GO_ORDER
*      IMPORTING
*        RESPONSE_SUCCESS         = GETBYID_RESPONSE_SUCCESS
*        RESPONSE_ERROR           = GETBYID_RESPONSE_ERROR
*      EXCEPTIONS
*        SYSTEM_MAPPING_NOT_FOUND = 1
*        NO_LINE_SELECTED         = 2
*        OTHERS                   = 3.
*    IF SY-SUBRC <> 0.
**          IMPLEMENT SUITABLE ERROR HANDLING HERE
*    ENDIF.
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
