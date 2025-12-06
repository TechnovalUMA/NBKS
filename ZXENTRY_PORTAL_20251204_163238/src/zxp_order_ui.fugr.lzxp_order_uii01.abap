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
