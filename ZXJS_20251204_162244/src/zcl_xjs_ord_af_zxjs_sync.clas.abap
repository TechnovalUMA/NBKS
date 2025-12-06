CLASS ZCL_XJS_ORD_AF_ZXJS_SYNC DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES IF_BADI_INTERFACE .
    INTERFACES /DBE/IF_OE_ACTION_FIN .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_XJS_ORD_AF_ZXJS_SYNC IMPLEMENTATION.


  METHOD /DBE/IF_OE_ACTION_FIN~FINALIZE.
*& ------------------------------------------------------------------- *
    DATA LO_ORDER          TYPE REF TO /DBE/CL_ORDER.
    DATA LV_STATUS_LEVEL   TYPE /DBE/OE_AC_STATUS_LEVEL.
    DATA LT_SPLNR          TYPE TABLE OF /DBE/SPLNR.

    FIELD-SYMBOLS <VBAP>   TYPE /DBE/VBAP_COM.
    FIELD-SYMBOLS <SPLIT>  TYPE /DBE/SPLIT_COM.
    FIELD-SYMBOLS <TASK>   TYPE /DBE/TASK_COM.
    FIELD-SYMBOLS <JOB>    TYPE /DBE/JOB_COM.
    FIELD-SYMBOLS <SPLHDR> TYPE /DBE/SPLHDR_COM.
    FIELD-SYMBOLS <SPLNR>  LIKE LINE OF LT_SPLNR.

    LO_ORDER ?= IO_ORD_OBJECT.

    CHECK IO_ORD_OBJECT->MS_OE_CONTROL-ACTVT <> /DBE/CL_ORDER_ENGINE=>C_ACTVT_DISPLAY.
*& ------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

    IF IS_ACTION-STATUS IS NOT INITIAL.
      IF IS_ACTION-CANCEL IS INITIAL.
        CALL METHOD LO_ORDER->MO_STATUS->SET
          EXPORTING
            IV_STATUS_ID = IS_ACTION-STATUS_ID.

      ELSE.
        CALL METHOD LO_ORDER->MO_STATUS->RESET
          EXPORTING
            IV_STATUS_ID = IS_ACTION-STATUS_ID.
      ENDIF.

      LV_STATUS_LEVEL = /DBE/CL_OE_STAT_ID=>READ_STATUS_LEVEL( IS_ACTION-STATUS_ID ).
    ELSE.
      LV_STATUS_LEVEL = IS_ACTION-EXE_LEVEL.
    ENDIF.

    REFRESH LT_SPLNR.

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

    CASE LV_STATUS_LEVEL.
      WHEN /DBE/CL_ORDER_ENGINE=>C_AC_HEADER.

*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.
*
*        "Set Item Status
        LOOP AT LO_ORDER->MT_VBAP_COM ASSIGNING <VBAP> WHERE SLCTD = 'X' AND CHGND = 'I'.
          DATA(VBAP) = <VBAP>.
          VBAP-ITSTAT = 'I070'.
          LO_ORDER->ITEM_STATUS_SET( VBAP ).
        ENDLOOP.

      WHEN /DBE/CL_ORDER_ENGINE=>C_AC_SPLHDR.
      WHEN /DBE/CL_ORDER_ENGINE=>C_AC_JOB.
      WHEN /DBE/CL_ORDER_ENGINE=>C_AC_TASK.
      WHEN /DBE/CL_ORDER_ENGINE=>C_AC_ITEM.
*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.
      WHEN OTHERS.
    ENDCASE.

    CHECK LO_ORDER->MS_VBAK_COM-CHGND NE /DBE/CL_ORDER=>CV_DELETE. "N.1729616

    " Set Header Status
    LO_ORDER->HEADER_STATUS_SET( ).
*& ------------------------------------------------------------------- *




















































**& ------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*****************& ------------------------------------------------------------------- *
***************    DATA LT_RETURN      TYPE BAPIRET2_T.
***************    DATA LO_ORDER       TYPE REF TO /DBE/CL_ORDER.
***************    DATA LO_ORDER_SLCTD TYPE REF TO /DBE/CL_ORDER_SLCTD.
*****************& ------------------------------------------------------------------- *
***************    LO_ORDER ?= IO_ORD_OBJECT.
***************
***************    CREATE OBJECT LO_ORDER_SLCTD.
***************    LO_ORDER_SLCTD->SET_SLCTD( LO_ORDER ).
***************
****************    LO_ORDER->INT_SLCTD_RESET_ALL( IV_TABNAME = 'MT_VBAP_COM' ).
***************
***************    LO_ORDER->MO_DOCFLOW->CREATE(
***************      EXPORTING
***************        IV_BOROBJ = /DBE/CL_ORDER_ENGINE=>C_BO_DBM_ORDER
****************        IV_BOROBJ = /DBE/CL_ORDER_ENGINE=>C_DF_DBM_ORDER
***************        IV_SEQNO  = /DBE/CL_SUBORDER_DOCFLOW_LINK=>
****************        IV_SEQNO  = /DBE/CL_SUBORDER_DOCFLOW_LINK=>C_SEQNUM_ITEM_ITEM
***************        IO_ORDER  = LO_ORDER
***************      IMPORTING
***************        ET_RETURN = LT_RETURN ).
***************
***************    LO_ORDER->BAL_ADD_BAPIRET2( LT_RETURN ).
***************    LOOP AT LT_RETURN ASSIGNING <LS_RETURN>.
***************      IF <LS_RETURN>-TYPE CA 'AE'.
***************        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
***************      ENDIF.
***************    ENDLOOP.
**& ------------------------------------------------------------------- *
*    DATA: LO_SRS TYPE REF TO /DBE/CL_ORD_SRS_ORDER.
**& ------------------------------------------------------------------- *
*    CHECK SY-TCODE(10) = '/DBE/ORDER'.
**& ------------------------------------------------------------------- *
*    MO_ORDER ?= IO_ORD_OBJECT.
*    LO_SRS = NEW #( MO_ORDER ).
*
*    IF LINE_EXISTS( MO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ] ).
*      LO_SRS ?= MO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ]-OBJREF.
*    ENDIF.
**& ------------------------------------------------------------------- *
*    IF ( MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE OR
*         MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE OR
*         MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).
*
*      INITIALIZE_XJS_WORKSPACE( ).
*
*      CASE MO_ORDER->MS_OE_CONTROL-EVENT.
*        WHEN 'ORD_GET'.       " SYNC AT THE MOMENT OF OPENING
*          SYNC_FROM_ORD_GET( ).
**& ------------------------------------------------------------------- *
*        WHEN 'ORD_SAVE'.
*          CASE MO_ORDER->MS_DIALOG_CONTROL-ACTVT.
*            WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE.
*
*              MO_XJS_JOB->CREATE_V2_JOB_WITH_ENRICHMENT(
*                EXPORTING
*                  COMPANY_CODE     = ME->MS_SYSTEM_MAP-BUKRS
*                  SERVER           = ME->MS_SYSTEM_MAP-SERVER
*                  REQUEST_BODY     = BUILD_REQUEST_FOR_JOB_CREATE( )
*                IMPORTING
*                  RESPONSE_SUCCESS = DATA(CREATE_RESPONSE_SUCCESS)
*                  RESPONSE_ERROR   = DATA(CREATE_RESPONSE_ERROR)
*              ).
*              IF CREATE_RESPONSE_ERROR IS NOT INITIAL.
*                IF SY-UNAME = 'AHMED.NASR'.
*                  BREAK-POINT.
*                ENDIF.
*                MESSAGE |{ CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION } - { CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-REMEDIATION }| TYPE 'I' DISPLAY LIKE 'E'.
*              ELSE.
**               USING THE RESPONSE BODY TO ADD XENTRY DETAIL IN VSS ORDER
*                SET_XENTRY_DATA_FOR_ORDER( CREATE_RESPONSE_SUCCESS = CREATE_RESPONSE_SUCCESS ).
*              ENDIF.
*            WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_DISPLAY.
*            WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE.
*            WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY.
*            WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_DELETE.
*            WHEN OTHERS.
*          ENDCASE.
*        WHEN 'ORD_CLOSE'.      " CANCEL JOB
**        CANCEL_ORDER( ).
*        WHEN 'BILLING_CREATE'. " ARCHIVE JOB AFTER ORDER INVOICING
*        WHEN 'ORD_DELETE'.     " DELETE JOB
**         DELETE_ORDER( ).
**& ------------------------------------------------------------------- *
*        WHEN OTHERS.
*      ENDCASE.
*    ELSE.
*    ENDIF.
  ENDMETHOD.
ENDCLASS.
