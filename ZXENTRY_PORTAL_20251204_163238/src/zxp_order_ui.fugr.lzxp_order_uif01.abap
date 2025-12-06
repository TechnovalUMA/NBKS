*----------------------------------------------------------------------*
***INCLUDE LZXJS_ORDER_UIF01.
*----------------------------------------------------------------------*
*&---------------------------------------------------------------------*
*& Form READDATA_9001
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM READDATA_9001 .
  STATICS:
    SV_INITIAL(1) TYPE C,
    LV_UNAME      LIKE SY-UNAME.
*     lv_status                TYPE status_vb.

  DATA:
    LT_PARAMETERS_EXT        TYPE USTYP_T_PARAMETERS WITH HEADER LINE.

  FIELD-SYMBOLS:
    <PARAMETERS>             LIKE LINE OF LT_PARAMETERS_EXT.

*   Fill Job Details or clear the ui structure /DBE/job_com
  IF GO_ORDER->MT_JOB_DETAIL IS NOT INITIAL.
    READ TABLE GO_ORDER->MT_JOB_DETAIL INTO /DBE/JOB_COM INDEX 1.
    READ TABLE GO_ORDER->MT_JOB_COM WITH KEY JOBNR = /DBE/JOB_COM-JOBNR
      TRANSPORTING NO FIELDS.
    IF SY-SUBRC <> 0.
      GV_JOBNEW = 'X'.
    ELSE.
      CLEAR GV_JOBNEW.
    ENDIF.
    REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
    APPEND /DBE/JOB_COM TO GO_ORDER_UI->MT_JOB_DETAIL.
    IF /DBE/JOB_COM-JOBNR = '000000'.
      CLEAR /DBE/JOB_COM.
    ENDIF.
  ELSE.
    READ TABLE GO_ORDER->MT_JOB_COM INTO /DBE/JOB_COM
      WITH KEY SLCTD_EXT = GC_XFLAG.
    IF SY-SUBRC = 0 AND /DBE/JOB_COM-JOBNR <> '000000'.
      CLEAR GV_JOBNEW.
      REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
      APPEND /DBE/JOB_COM TO GO_ORDER_UI->MT_JOB_DETAIL.
    ELSE.
      GV_JOBNEW = 'X'.
      REFRESH GO_ORDER_UI->MT_JOB_DETAIL.
      CLEAR /DBE/JOB_COM.
    ENDIF.
  ENDIF.

  "call BAdI to initialice the job detail structur
  IF GO_BADI_ORDER_UI_MAIN IS NOT BOUND.
    TRY.
        GET BADI GO_BADI_ORDER_UI_MAIN.
      CATCH CX_BADI_NOT_IMPLEMENTED.
      CATCH CX_BADI_MULTIPLY_IMPLEMENTED.
      CATCH CX_SY_DYN_CALL_ILLEGAL_METHOD.
    ENDTRY.
  ENDIF.

  IF GO_BADI_ORDER_UI_MAIN IS BOUND.
*   determine search screen via badi
    TRY.
        CALL BADI GO_BADI_ORDER_UI_MAIN->INIT_JOB_DETAIL_2000
          EXPORTING
            IO_ORDER      = GO_ORDER
          CHANGING
            CS_JOB_DETAIL = /DBE/JOB_COM.
      CATCH CX_SY_DYN_CALL_ILLEGAL_METHOD.
    ENDTRY.
  ENDIF.

  IF /DBE/JOB_COM-JOBNR IS INITIAL.

*   read actual user parameters if necessary
    LV_UNAME = SY-UNAME.
    CALL FUNCTION 'SUSR_USER_PARAMETERS_GET'
      EXPORTING
        USER_NAME       = LV_UNAME
      TABLES
        USER_PARAMETERS = LT_PARAMETERS_EXT
      EXCEPTIONS
        OTHERS          = 1.
    IF SY-SUBRC <> 0.
      MESSAGE I124(01) WITH LV_UNAME.
      EXIT.
    ENDIF.

*   modify screen fields with user parameters
    LOOP AT LT_PARAMETERS_EXT ASSIGNING <PARAMETERS>.
      CASE <PARAMETERS>-PARID.
        WHEN '/DBE/ORD_PRTJOB'.
          /DBE/JOB_COM-JOB_PRT = <PARAMETERS>-PARVA.
        WHEN '/DBE/ORD_PRTJOB0'.
          /DBE/JOB_COM-JOB_SPL_PRT = <PARAMETERS>-PARVA.
        WHEN '/DBE/ORD_UPDTJOB'.
          /DBE/JOB_COM-JOB_UPD = <PARAMETERS>-PARVA.

          "field sync_job_taks will be defaulted always DBM800
*        WHEN '/DBE/ORD_SYNC_J_T'.
*          /DBE/job_com-sync_job_task = <parameters>-parva.
      ENDCASE.
    ENDLOOP.

* fill currency fields if necessary with currency from header
    /DBE/JOB_COM-PRICE_JOB_K1      = GO_ORDER->MS_VBAK_COM-KFPREIS_K1.
    /DBE/JOB_COM-PRICE_JOB_LBR_K1  = GO_ORDER->MS_VBAK_COM-KFPREIS_K1.
    /DBE/JOB_COM-PRICE_JOB_PART_K1 = GO_ORDER->MS_VBAK_COM-KFPREIS_K1.
    /DBE/JOB_COM-PRICE_JOB_K2      = GO_ORDER->MS_VBAK_COM-KFPREIS_K2.
    /DBE/JOB_COM-PRICE_JOB_LBR_K2  = GO_ORDER->MS_VBAK_COM-KFPREIS_K2.
    /DBE/JOB_COM-PRICE_JOB_PART_K2 = GO_ORDER->MS_VBAK_COM-KFPREIS_K2.
    /DBE/JOB_COM-WAERK             = GO_ORDER->MS_VBAK_COM-WAERK.
    /DBE/JOB_COM-PRICE_LIMIT_CUKY  = GO_ORDER->MS_VBAK_COM-WAERK.

    "field sync_job_taks will be defaulted always DBM800
    /DBE/JOB_COM-SYNC_JOB_TASK     = 'X'.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_EMPL_NAME_9001
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM SET_EMPL_NAME_9001 .
  DATA: LV_DUMMY TYPE C.


  IF NOT /DBE/JOB_COM-IDENT_USER IS INITIAL.
    CLEAR /DBE/JOB_COM-PNAME.
    CALL METHOD /DBE/CL_TM_SERVICES=>GET_ENAME
      EXPORTING
        IM_PERNR         = /DBE/JOB_COM-IDENT_USER
      RECEIVING
        EX_ENAME         = /DBE/JOB_COM-PNAME
      EXCEPTIONS
        NO_PERSON_RECORD = 1
        OTHERS           = 2.

  ELSE.
    CLEAR /DBE/JOB_COM-IDENT_USER.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_JOB_TYPE_DESCR_9001
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM SET_JOB_TYPE_DESCR_9001 .
  DATA: LV_JT_BEZEI TYPE /DBE/DESCR.
  CLEAR /DBE/JOB_COM-JOB_TYPE_BEZEI.
  IF /DBE/JOB_COM-JOB_TYPE IS NOT INITIAL.
    SELECT JOB_TYPE_BEZEI INTO LV_JT_BEZEI FROM /DBE/C_JOB_TYPET WHERE JOB_TYPE = /DBE/JOB_COM-JOB_TYPE
                                                AND     SPRAS    = SY-LANGU.
    ENDSELECT.
    /DBE/JOB_COM-JOB_TYPE_BEZEI = LV_JT_BEZEI.
  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_JOB_REJECT_DESCR_9001
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM SET_JOB_REJECT_DESCR_9001 .
*  DATA: LV_JR_BEZEI TYPE BEZEI40.
*
*  CLEAR /DBE/S_ORD_JOB_UI-ABGRU_TXT.
*
*  IF /DBE/JOB_COM-ABGRU IS NOT INITIAL.
*    SELECT BEZEI INTO LV_JR_BEZEI FROM TVAGT WHERE SPRAS = SY-LANGU
*                                             AND   ABGRU = /DBE/JOB_COM-ABGRU.
*    ENDSELECT.
*    /DBE/S_ORD_JOB_UI-ABGRU_TXT = LV_JR_BEZEI.
*  ENDIF.
ENDFORM.
*&---------------------------------------------------------------------*
*& Form LIST_XENTRY_JOBS
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM LIST_XENTRY_JOBS.

  DATA: LV_MSG_DUMMY  TYPE C.

  CLEAR: SEARCH_JOB_RESPONSE_SUCCESS, SEARCH_JOB_RESPONSE_ERROR.

  IF LO_XJS_JOB IS NOT BOUND.
    LO_XJS_JOB = ZCL_XJS_JOB=>GET_INSTANCE( ).
  ENDIF.

  PERFORM INITIALIZE_XJS.

  CHECK S_SYSTEM_MAP IS NOT INITIAL.

  IF GO_ORDER->MS_VBAK_COM-VBELN IS NOT INITIAL AND GO_ORDER->MS_VBAK_COM-VBELN <> ORDER_NUMBER.
    ORDER_NUMBER = GO_ORDER->MS_VBAK_DB-VBELN.
  ENDIF.

  LO_XJS_JOB->GET_V2_JOBS(
    EXPORTING
      COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
      SERVER           = S_SYSTEM_MAP-SERVER
      IT_PARAMETERS    = VALUE #(                 " table for name value pairs
*                                 IF ORDER NUMBER IS SUPPLIED THEN BY ORDER OTHERWISE GET EVERYTHING
*                                  ( NAME = 'freeTextSearchParam'      VALUE = COND #( WHEN ORDER_NUMBER IS NOT INITIAL AND SY-UCOMM <> 'XJS_JOB_LINK' THEN |{ ORDER_NUMBER ALPHA = OUT }|
*                                                                                      ELSE '' ) )
                                  ( NAME = 'orderId'      VALUE = COND #( WHEN ORDER_NUMBER IS NOT INITIAL AND SY-UCOMM <> 'XJS_JOB_LINK' THEN |{ ORDER_NUMBER ALPHA = OUT }| ) )

* A job with job type XJS4DMS is linked to a DMS Order in a Dealer Management System using the XJS4DMS interface.
* A job with job type PROCESS is linked to a DMS Order in a Dealer Management System using the DMS1.4/2.4 interface
* Otherwise the job type is UNLINKED_JOB only visible in XENTRY Portal.
* Valid values: PROCESS, XJS4DMS, UNLINKED_JOB
                                  ( NAME = 'jobType'      VALUE = COND #(
                                                                          WHEN SY-UCOMM = 'XJS_JOB_VIEW_WEB' THEN 'XJS4DMS'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_LINK'     THEN 'UNLINKED_JOB'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_UNLINK'   THEN 'XJS4DMS'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_ARCHIVE'  THEN 'XJS4DMS'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_CANCEL'   THEN 'XJS4DMS'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_DELETE'   THEN 'UNLINKED_JOB'
                                                                        )
                                  )

** The state of the job. Once the job is in state ARCHIVED, the state cannot be changed.
** Valid Values: ACCEPTANCE_DATE_PENDING, ACCEPTANCE_DATE_CONFIRMED, ACCEPTANCE_PREPARED, ACCEPTANCE_COMPLETED,
** VEHICLE_REPAIR_STARTED, VEHICLE_REPAIR_COMPLETED, VEHICLE_READY_FOR_PICKUP, ACTIVITY_COMPLETED, ARCHIVED, CANCELED
*                                  ( NAME = 'stateFilters' VALUE = COND #(
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_VIEW_WEB' THEN ''
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_LINK'     THEN ''
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_UNLINK'   THEN ''
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_ARCHIVE'  THEN ''
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_CANCEL'   THEN ''
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_DELETE'   THEN ''
*                                                                        )
*                                  )
                                  ( NAME = 'limit'        VALUE = '10000' )
                                  ( NAME = 'orderBy'      VALUE = 'ORDER_ID_DESC,CREATION_DATE_DESC, STATE_ORDER_ASC, ACCEPTANCE_DATE_ASC' )
      )
    IMPORTING
      RESPONSE_SUCCESS = SEARCH_JOB_RESPONSE_SUCCESS
      RESPONSE_ERROR   = SEARCH_JOB_RESPONSE_ERROR
  ).
  IF SEARCH_JOB_RESPONSE_SUCCESS IS NOT INITIAL.

    LT_ALV_2100 = VALUE #(
                           FOR LINE IN SEARCH_JOB_RESPONSE_SUCCESS-ENTRIES
*                           WHERE ( ORDERID = GO_ORDER->MS_VBAK_DB-VBELN
**                             AND
**                                     (
**                                       STATE   <> 'ARCHIVED'
**                             AND
**                                       STATE   <> 'CANCELED'
**                                     )
*                                 )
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

    IF LT_ALV_2100 IS INITIAL.
*     Unable to read Job data from XENTRY Portal.Order & is not linked to a Job
      MESSAGE I009(ZXJS) WITH ORDER_NUMBER.
      GO_ORDER->MO_BAL->ADD_SYMESSAGE( ) .
      GO_ORDER->MO_BAL->SAVE( ).
      RETURN.
    ENDIF.

    CASE SY-UCOMM.
      WHEN 'XJS_JOB_LINK'.
        DELETE LT_ALV_2100 WHERE VSS_ORDER_ID IS NOT INITIAL.
      WHEN 'XJS_JOB_UNLINK'.
        DELETE LT_ALV_2100 WHERE VSS_ORDER_ID <> ORDER_NUMBER.
      WHEN 'XJS_JOB_ARCHIVE'.
        DELETE LT_ALV_2100 WHERE VSS_ORDER_ID <> ORDER_NUMBER AND JOB_STATE <> 'ARCHIVED'.
      WHEN 'XJS_JOB_CANCEL'.
        DELETE LT_ALV_2100 WHERE VSS_ORDER_ID <> ORDER_NUMBER AND JOB_STATE <> 'CANCELED'.
      WHEN 'XJS_JOB_DELETE'.
        DELETE LT_ALV_2100 WHERE VSS_ORDER_ID <> ORDER_NUMBER.
      WHEN OTHERS.
    ENDCASE.

*    CALL DIALOG SCREEN AND DISPLAY NEW ALV CONTROL
    CALL SCREEN 2100 STARTING AT 10 5.
    IF OK_CODE = 'CANCEL'.
**     Syncing with a Xentry Job Aborted!
*      MESSAGE W011(ZXJS).
*      GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
*      GO_ORDER->MO_BAL->SAVE( ).
      RETURN.
    ELSE.
      CLEAR: LT_ROWS, LS_ROWS.

      CALL METHOD O_GRID_2100->GET_SELECTED_ROWS
        IMPORTING
          ET_INDEX_ROWS = LT_ROWS.

*     SHOULD PASS A LIST OF SELECTED IDENTIIERS
      IF LINES( LT_ROWS ) > 1.
**       Multiple xentry job identifiers were selected &2
*        MESSAGE S013(ZXJS) WITH ORDER_NUMBER.
*        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
*        GO_ORDER->MO_BAL->SAVE( ).
        T_IDENTIFIER = VALUE #(
                                FOR SEL_LINE IN LT_ROWS
                                (
                                  LT_ALV_2100[ SEL_LINE-INDEX ]-XJS_ID
                                )
        ).

**       Xentry job identifier &1 was selected
*        MESSAGE S013(ZXJS) WITH ORDER_NUMBER.
*        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
*        GO_ORDER->MO_BAL->SAVE( ).

      ELSEIF LINES( LT_ROWS ) = 1.

        INDEX      = LT_ROWS[ 1 ]-INDEX.
        IDENTIFIER = LT_ALV_2100[ INDEX ]-XJS_ID.
        APPEND IDENTIFIER TO T_IDENTIFIER.

**       Xentry job identifier &1 was selected &2
*        MESSAGE S012(ZXJS) WITH IDENTIFIER ORDER_NUMBER.
*        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
*        GO_ORDER->MO_BAL->SAVE( ).
      ELSEIF LINES( LT_ROWS ) = 0.
*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.
        RAISE NO_LINE_SELECTED.
      ENDIF.
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form INITIALIZE_XJS
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM INITIALIZE_XJS .

  CALL FUNCTION 'OWN_LOGICAL_SYSTEM_GET'
    IMPORTING
      OWN_LOGICAL_SYSTEM = OWN_LOGICAL_SYSTEM.

  SELECT
    FROM ZXP_SYSTEM_MAP
  FIELDS *
   WHERE SYSID = @OWN_LOGICAL_SYSTEM
     AND BUKRS = @GO_ORDER->MS_VBAK_COM-BUKRS_VF
    INTO CORRESPONDING FIELDS OF TABLE @T_SYSTEM_MAP.
  IF T_SYSTEM_MAP IS INITIAL.
    RAISE SYSTEM_MAPPING_NOT_FOUND.
    RETURN.
  ELSE.
    IF LINE_EXISTS( T_SYSTEM_MAP[ IS_DEFAULT = 'X' ] ).
      S_SYSTEM_MAP = T_SYSTEM_MAP[ IS_DEFAULT = 'X' ].
    ELSEIF LINE_EXISTS( T_SYSTEM_MAP[ IS_DEFAULT = ' ' ] ).
      S_SYSTEM_MAP = T_SYSTEM_MAP[ IS_DEFAULT = ' ' ].
    ENDIF.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form CLEAR_XENTRY_DATA_FROM_ORDER
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> GO_ORDER
*&---------------------------------------------------------------------*
FORM CLEAR_XENTRY_DATA_FROM_ORDER  USING GO_ORDER TYPE REF TO /DBE/CL_ORDER.

  IF GO_ORDER IS BOUND.
    LOOP AT GO_ORDER->MT_VBAP_COM INTO DATA(LS_VBAP_COM).
      LS_VBAP_COM = VALUE #( BASE LS_VBAP_COM
                             ZZ_CC_IDENTIFIER    = ''
                             ZZ_ITEM_IDENTIFIER  = ''
                             ZZ_ITEM_ETAG        = ''
                             ZZ_ITEM_ORIGIN      = ''
                             ZZ_ITEM_DMS_ORIGIN  = ''
                             ZZ_ITEM_IS_CRITICAL = ''
      ).
      APPEND LS_VBAP_COM TO GO_ORDER->MT_ITEM_DETAIL.
      GO_ORDER->ITEM_CHANGE( ).
    ENDLOOP.

    LOOP AT GO_ORDER->MT_JOB_COM INTO DATA(LS_JOB_COM).
      LS_JOB_COM = VALUE #( BASE LS_JOB_COM
                            ZZ_CC_IDENTIFIER    = ''
                            ZZ_CC_ETAG          = ''
                            ZZ_CC_TYPE          = ''
                            ZZ_CC_ORIGIN        = ''
                            ZZ_SM_SELECTED      = ''
                            ZZ_TERMINATION_DATE = ''
                            ZZ_RETENTION_TIME   = ''
      ).
      APPEND LS_JOB_COM TO GO_ORDER->MT_JOB_DETAIL.
      GO_ORDER->JOB_CHANGE( ).
    ENDLOOP.

    GO_ORDER->MS_HEADER_DETAIL = GO_ORDER->MS_VBAK_COM.
    GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_HEADER_DETAIL
                                          ZZ_JOB_IDENTIFIER = ''
                                          ZZ_JOB_ETAG       = ''
                                          ZZ_JOB_ORIGIN     = ''
    ).
    GO_ORDER->HEADER_CHANGE( ).
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_XENTRY_DATA_FOR_ORDER
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> CREATE_RESPONSE_SUCCESS
*&---------------------------------------------------------------------*
FORM SET_XENTRY_DATA_FOR_ORDER  USING CREATE_RESPONSE_SUCCESS TYPE ZXJST_T_JOB_POST_RES.

*   HEADER
  GO_ORDER->MS_HEADER_DETAIL = GO_ORDER->MS_VBAK_COM.
  GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_HEADER_DETAIL
                                        ZZ_JOB_IDENTIFIER = CREATE_RESPONSE_SUCCESS-IDENTIFIER
                                        ZZ_JOB_ETAG       = REPLACE( VAL = CREATE_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                        ZZ_JOB_ORIGIN     = CREATE_RESPONSE_SUCCESS-INITIATOR
                                      ).
  GO_ORDER->HEADER_CHANGE( ).

*   JOBS
  LOOP AT GO_ORDER->MT_JOB_COM INTO DATA(JOB) WHERE JOBNR <> '000000'.

    IF LINE_EXISTS( CREATE_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
      DATA(CC_LINE) = CREATE_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].
      JOB = VALUE #( BASE JOB
                     ZZ_CC_IDENTIFIER    = CC_LINE-IDENTIFIER
                     ZZ_CC_ETAG          = REPLACE( VAL = CC_LINE-ETAG PCRE = '"' WITH = '' OCC = 0 )
                     ZZ_CC_TYPE          = COND #( WHEN CC_LINE-TYPE = 'UNASSIGNED'       THEN '1'
                                                   WHEN CC_LINE-TYPE = 'MAINTENANCE'      THEN '2'
                                                   WHEN CC_LINE-TYPE = 'COMPLAINT'        THEN '3'
                                                   WHEN CC_LINE-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                  )
                     ZZ_CC_ORIGIN        = CC_LINE-ORIGIN
                     ZZ_SM_SELECTED      = ''
                     ZZ_TERMINATION_DATE = ''
                     ZZ_RETENTION_TIME   = ''
                   ).
      APPEND JOB TO GO_ORDER->MT_JOB_DETAIL.
      GO_ORDER->JOB_CHANGE( ).

*       ITEMS
      LOOP AT CC_LINE-OPERATIONS INTO DATA(CC_OPERATION).
        IF LINE_EXISTS( GO_ORDER->MT_VBAP_COM[ JOBS = CC_LINE-DMSEXTERNALID POSNR = CC_OPERATION-DMSEXTERNALID ] ).
          DATA(ITEM_O) = GO_ORDER->MT_VBAP_COM[ JOBS = CC_LINE-DMSEXTERNALID POSNR = CC_OPERATION-DMSEXTERNALID ].

          ITEM_O = VALUE #( BASE ITEM_O
                            ZZ_CC_IDENTIFIER    = CC_LINE-IDENTIFIER
                            ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                            ZZ_ITEM_ETAG        = REPLACE( VAL = CC_OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                            ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN
                            ZZ_ITEM_IS_CRITICAL = ''
          ).
          APPEND ITEM_O TO GO_ORDER->MT_ITEM_DETAIL.
          GO_ORDER->ITEM_CHANGE( ).
        ENDIF.
      ENDLOOP.

      LOOP AT CC_LINE-PARTS INTO DATA(CC_PART).
        IF LINE_EXISTS( GO_ORDER->MT_VBAP_COM[ JOBS = CC_LINE-DMSEXTERNALID POSNR = CC_PART-DMSEXTERNALID ] ).
          DATA(ITEM_P) = GO_ORDER->MT_VBAP_COM[ JOBS = CC_LINE-DMSEXTERNALID POSNR = CC_PART-DMSEXTERNALID ].

          ITEM_P = VALUE #( BASE ITEM_P
                            ZZ_CC_IDENTIFIER    = CC_LINE-IDENTIFIER
                            ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                            ZZ_ITEM_ETAG        = REPLACE( VAL = CC_PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                            ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                            ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL IS NOT INITIAL THEN ABAP_TRUE ELSE ABAP_FALSE )
          ).
          APPEND ITEM_P TO GO_ORDER->MT_ITEM_DETAIL.
          GO_ORDER->ITEM_CHANGE( ).
        ENDIF.
      ENDLOOP.
    ENDIF.
  ENDLOOP.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form INIT_ITEM_DETAIL
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> ABAP_TRUE
*&      <-- ITEM
*&---------------------------------------------------------------------*
FORM INIT_ITEM_DETAIL  USING    IV_NO_DELETE_ITEM_DETAIL TYPE ABAP_BOOL
                       CHANGING CS_ITEM_DETAIL TYPE /DBE/S_POS.

  DATA: LT_ITCATV           TYPE TABLE OF /DBE/C_ITCATV,
        LS_ITCAT            LIKE LINE OF LT_ITCATV,
        LV_ITCAT            LIKE CS_ITEM_DETAIL-ITCAT,
        LT_FIRMA            TYPE TABLE OF /DBE/P_MATERIAL_FIRMA,
        LT_LAGER            TYPE TABLE OF /DBE/P_MATERIAL_LAGER,
        IV_SPART            TYPE /DBE/VBAK_COM-SPART,
        LV_INIT_ITEM        TYPE FLAG VALUE ABAP_FALSE,
        LS_ITEM_DETAIL      TYPE /DBE/S_POS,
        LO_ORD_PRICING      TYPE REF TO /DBE/CL_ORD_PRICING,
        LT_INSTANCE_PRICING TYPE /DBE/INSTANCE_PRICING_T,
        LS_VBAP             TYPE /DBE/VBAP_COM,
        LS_VBAK             TYPE /DBE/VBAK_COM,
        LV_FIRST_INITIAL    TYPE BOOLEAN,
        LO_ORD_CUSTOMIZING  TYPE REF TO /DBE/CL_ORD_CUSTOMIZING.

* get customizing flowerpot
  LO_ORD_CUSTOMIZING ?= GO_ORDER->OBJECT_GET(
    IV_CLASSNAME = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME
    IV_KEY       = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_KEY ).
  IF LO_ORD_CUSTOMIZING IS NOT BOUND.
    MESSAGE X030(/DBE/OE) WITH /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME.
  ENDIF.

  CLEAR CS_ITEM_DETAIL.

  IF GO_ORDER->MS_DIALOG_CONTROL-POSNR IS NOT INITIAL.
    READ TABLE GO_ORDER->MT_ITEM_DETAIL INTO CS_ITEM_DETAIL
      WITH KEY POSNR = GO_ORDER->MS_DIALOG_CONTROL-POSNR.
  ELSE.
    READ TABLE GO_ORDER->MT_ITEM_DETAIL INTO CS_ITEM_DETAIL INDEX 1.
  ENDIF.
  IF SY-SUBRC <> 0.
    PERFORM REFRESH_ITEM_DETAIL USING IV_SPART
                             CHANGING CS_ITEM_DETAIL.

    IF CS_ITEM_DETAIL-POSNR IS INITIAL.
      LV_INIT_ITEM = ABAP_TRUE.
      CALL METHOD GO_ORDER->GET_NEXT_POSNR
        RECEIVING
          RV_POSNR = CS_ITEM_DETAIL-POSNR.
    ENDIF.

*--> clear selected flag
    CALL METHOD GO_ORDER->RESET_EXT_SLCTD
      EXPORTING
        IV_TABNAME      = 'MT_VBAP_COM'
      EXCEPTIONS
        PARAMETER_ERROR = 1
        OTHERS          = 2.

    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                 WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
  ELSE.
* because of possible duplicate records in ct_item_detail, they must be deleted,
* otherwise the error /DBE/COMMON 562 is raised
    LV_FIRST_INITIAL = ABAP_TRUE.                           "N:1615583
    LOOP AT GO_ORDER->MT_ITEM_DETAIL INTO LS_ITEM_DETAIL.
      IF LS_ITEM_DETAIL-ITOBJID IS INITIAL.
        IF LV_FIRST_INITIAL = ABAP_TRUE.
          LV_FIRST_INITIAL = ABAP_FALSE.
          CONTINUE.
        ENDIF.
        DELETE GO_ORDER->MT_ITEM_DETAIL INDEX SY-TABIX.
      ENDIF.
    ENDLOOP.                                                "N:1615583

    IF IV_NO_DELETE_ITEM_DETAIL IS INITIAL.                 "N:2061721
      DELETE GO_ORDER->MT_ITEM_DETAIL INDEX 1.
    ELSE.
      DELETE GO_ORDER->MT_ITEM_DETAIL WHERE POSNR IS INITIAL.
    ENDIF.
  ENDIF.
*  else.
**  READ TABLE ct_item_detail INTO CS_ITEM_DETAIL INDEX 1.
**  DELETE ct_item_detail INDEX 1.
*  endif.

*--> initialize structure CS_ITEM_DETAIL with order-header data
*    (first call of item detail screen)
  IF CS_ITEM_DETAIL-AUFART IS INITIAL.
    LV_ITCAT = CS_ITEM_DETAIL-ITCAT.
    CLEAR CS_ITEM_DETAIL.
    MOVE-CORRESPONDING GO_ORDER->MS_VBAK_COM TO CS_ITEM_DETAIL.
    CLEAR CS_ITEM_DETAIL-NETWR.
    CLEAR CS_ITEM_DETAIL-VGUID.                             "N.2254274
    CS_ITEM_DETAIL-ITCAT = LV_ITCAT.
*    CS_ITEM_DETAIL-itcat = gs_dialog_control-init_itcat.
*      PERFORM CHANGE_PSTYV
*              CHANGING CS_ITEM_DETAIL.
    IF CS_ITEM_DETAIL-ITCAT IS NOT INITIAL.

*--> the item category ITCAT has been changed; now the corresponding
* new technical item category PSTYV will be determined.

      CALL FUNCTION '/DBE/ORD_DB_READ_ITCAT'
        EXPORTING
          IV_ITCAT                = CS_ITEM_DETAIL-ITCAT
        IMPORTING
          ES_ITCAT                = LS_ITCAT
        EXCEPTIONS
          ITEM_CATAGORY_NOT_FOUND = 1
          OTHERS                  = 2.

      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

      CS_ITEM_DETAIL-PSTYV = LS_ITCAT-PSTYV.
      CS_ITEM_DETAIL-PSTYLE = LS_ITCAT-PSTYLE.

    ENDIF.
  ENDIF.

*--> if posnr is initial... get next posnr
  IF CS_ITEM_DETAIL-POSNR IS INITIAL.
    LV_INIT_ITEM = ABAP_TRUE.
    CALL METHOD GO_ORDER->GET_NEXT_POSNR
      RECEIVING
        RV_POSNR = CS_ITEM_DETAIL-POSNR.
*      IF GS_2400_CNTL-MAX_POSNR > CS_ITEM_DETAIL-POSNR.
*        CS_ITEM_DETAIL-POSNR = GS_2400_CNTL-MAX_POSNR + 10.
*      ENDIF.
  ENDIF.

*--> initialize the item category; the item category could be initial
*    at the first screen call when no initial item category in the
*    screen control customizing was maintained
  IF CS_ITEM_DETAIL-ITCAT IS INITIAL.

    CALL FUNCTION '/DBE/ORD_DB_READ_VALID_ITCAT'
      EXPORTING
        IV_AUFART               = GO_ORDER->MS_VBAK_COM-AUFART
        IS_VBAK                 = GO_ORDER->MS_VBAK_COM
      TABLES
        ET_ITCATV               = LT_ITCATV
      EXCEPTIONS
        ITEM_CATAGORY_NOT_FOUND = 1
        OTHERS                  = 2.

    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    READ TABLE LT_ITCATV INTO LS_ITCAT INDEX 1.
    CS_ITEM_DETAIL-PSTYV = LS_ITCAT-PSTYV.
    CS_ITEM_DETAIL-ITCAT = LS_ITCAT-ITCAT.

*   fill Purchase Requisition Document Type (BSART)
    CS_ITEM_DETAIL-BSART  = LS_ITCAT-BSART.

  ELSEIF CS_ITEM_DETAIL-BSART IS INITIAL.

    CALL FUNCTION '/DBE/ORD_DB_READ_VALID_ITCAT'
      EXPORTING
        IV_AUFART               = GO_ORDER->MS_VBAK_COM-AUFART
        IS_VBAK                 = GO_ORDER->MS_VBAK_COM
      TABLES
        ET_ITCATV               = LT_ITCATV
      EXCEPTIONS
        ITEM_CATAGORY_NOT_FOUND = 1
        OTHERS                  = 2.

    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

*   determine purchase order type based on item category N:1950210
    READ TABLE LT_ITCATV INTO LS_ITCAT WITH KEY ITCAT = CS_ITEM_DETAIL-ITCAT.

*   fill Purchase Requisition Document Type (BSART)
    CS_ITEM_DETAIL-BSART  = LS_ITCAT-BSART.

  ENDIF.

* for external service with PO update load default purchase group N:1735953
  TRY.
      IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_EXT_SERVICE_WITH_PO( CS_ITEM_DETAIL-ITCAT ) = ABAP_TRUE.
        IF CS_ITEM_DETAIL-EKGRP IS INITIAL AND CS_ITEM_DETAIL-MATNR18 IS NOT INITIAL.
          CALL FUNCTION '/DBE/P_MAT_GET_PLANT_DATA'
            EXPORTING
              I_MATNR = CS_ITEM_DETAIL-MATNR18
              I_PLANT = CS_ITEM_DETAIL-WERKS
            IMPORTING
              E_EKGRP = CS_ITEM_DETAIL-EKGRP.
        ENDIF.
      ENDIF.
    CATCH /DBE/CX_ORD_INVALID_ITEM_CAT.
      MESSAGE E373(/DBE/COMMON) WITH CS_ITEM_DETAIL-ITCAT.
  ENDTRY.


* Screen text modification for options.
  TRY.
      IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE_ACCESSORIES( CS_ITEM_DETAIL-ITCAT ) EQ ABAP_TRUE OR
         LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL_ACCESSORIES( CS_ITEM_DETAIL-ITCAT )   EQ ABAP_TRUE.
        CS_ITEM_DETAIL-OPCLASS = 'A'. " Accessories
      ELSEIF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE( CS_ITEM_DETAIL-ITCAT ) EQ ABAP_TRUE OR
             LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL( CS_ITEM_DETAIL-ITCAT )   EQ ABAP_TRUE.

      ENDIF.
    CATCH /DBE/CX_ORD_INVALID_ITEM_CAT.
      MESSAGE E373(/DBE/COMMON) WITH CS_ITEM_DETAIL-ITCAT.
  ENDTRY.

  IF GO_ORDER->MS_VBAK_COM-ENGINE = 'FO'.
    "fill job number in case of fleet vehicle and model
    READ TABLE GO_ORDER->MT_VBAP_COM TRANSPORTING NO FIELDS WITH KEY POSNR = CS_ITEM_DETAIL-POSNR.
    IF SY-SUBRC <> 0.
      "it's a new item
      TRY.
          IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE( CS_ITEM_DETAIL-ITCAT ) = ABAP_TRUE OR
             LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL( CS_ITEM_DETAIL-ITCAT )   = ABAP_TRUE.
            IF CS_ITEM_DETAIL-JOBS IS INITIAL OR
               CS_ITEM_DETAIL-JOBS = '0'      OR
               CS_ITEM_DETAIL-JOBS = '000000'.
              CS_ITEM_DETAIL-JOBS = GO_ORDER->GET_NEXT_JOBNR( ).
            ELSE.
              READ TABLE GO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
              IF SY-SUBRC <> 0.
                CS_ITEM_DETAIL-JOBS = GO_ORDER->GET_NEXT_JOBNR( ).
              ENDIF.
            ENDIF.
          ELSE.
            IF NOT ( CS_ITEM_DETAIL-JOBS IS INITIAL OR
                     CS_ITEM_DETAIL-JOBS = '0'      OR
                     CS_ITEM_DETAIL-JOBS = '000000').
              "check if job exist otherwise delete
              READ TABLE GO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
              IF SY-SUBRC <> 0.
                CLEAR CS_ITEM_DETAIL-JOBS.
              ENDIF.
            ENDIF.
          ENDIF.
        CATCH /DBE/CX_ORD_INVALID_ITEM_CAT.
      ENDTRY.
    ENDIF.
  ENDIF.

*--> save details from formerly processed item
  MOVE-CORRESPONDING CS_ITEM_DETAIL TO LS_ITEM_DETAIL.

  IF LV_INIT_ITEM = ABAP_TRUE.
*     Initialize & fill pricing reference fields _k1 & _k2
*     Get pricing flowerpot
    LO_ORD_PRICING ?= GO_ORDER->OBJECT_GET(
      IV_CLASSNAME = /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME
      IV_KEY       = /DBE/CL_ORD_PRICING=>CV_OBJECT_KEY
    ).
    IF LO_ORD_PRICING IS NOT BOUND.
      MESSAGE A030(/DBE/OE) WITH /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME.
    ENDIF.

    LT_INSTANCE_PRICING  = LO_ORD_PRICING->INSTANCE_GET_ALL( ).

    MOVE-CORRESPONDING CS_ITEM_DETAIL TO LS_VBAP.
    LS_VBAK = GO_ORDER->MS_VBAK_COM.

    CALL FUNCTION '/DBE/MAP_KOMV_TO_COND_FIELDS'
      EXPORTING
        IT_INSTANCE_PRICING = LT_INSTANCE_PRICING
      CHANGING
        CS_VBAK             = LS_VBAK
        CS_VBAP             = LS_VBAP.

    CS_ITEM_DETAIL = LS_VBAP.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form EXTRACT_LTEXT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*& -->  p1        text
*& <--  p2        text
*&---------------------------------------------------------------------*
FORM EXTRACT_LTEXT .
  IF GO_ORDER IS BOUND.
    DATA: LV_DUMMY  TYPE C,
          LV_TDNAME TYPE TDOBNAME.
    FIELD-SYMBOLS: <JOB>  TYPE /DBE/JOB_COM,
                   <TASK> TYPE /DBE/TASK_COM.

*--> Get the instance of /DBE/cl_ord_text. Here are kept all texts
*    instances
    IF MO_CL_ORD_TEXT IS NOT BOUND.
      MO_CL_ORD_TEXT ?= GO_ORDER->OBJECT_GET(
        IV_CLASSNAME = /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME
        IV_KEY       = /DBE/CL_ORD_TEXT=>CV_OBJECT_KEY
      ).
      IF MO_CL_ORD_TEXT IS NOT BOUND.
        MESSAGE E030(/DBE/OE) WITH /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME INTO LV_DUMMY.
        GO_ORDER->BAL_ADD_SYMESSAGE( ).
      ENDIF.
    ENDIF.

    MO_CL_ORD_TEXT->GET_ALL_INSTANCES(
      RECEIVING
        RT_LTEXT_INSTANCES = DATA(LT_LTEXT_INSTANCES)                 " Longtext: Instance table
    ).

    LOOP AT MT_JOB_COM ASSIGNING <JOB> WHERE JOBNR <> '000000'.
      CLEAR LV_TDNAME.
      LV_TDNAME = |{ <JOB>-VBELN }{ <JOB>-JOBNR }|.
      IF LINE_EXISTS( LT_LTEXT_INSTANCES[ TDOBJECT = '/DBE/O_JOB' TDNAME = LV_TDNAME ] ).
        MT_LTEXT_COM = CORRESPONDING #( BASE ( MT_LTEXT_COM )
                                              LT_LTEXT_INSTANCES[ TDOBJECT = '/DBE/O_JOB' TDNAME = LV_TDNAME ]-MO_LTEXT->MT_LTEXT ).
        MT_LTEXT_DB  = CORRESPONDING #( BASE ( MT_LTEXT_DB )
                                              LT_LTEXT_INSTANCES[ TDOBJECT = '/DBE/O_JOB' TDNAME = LV_TDNAME ]-MO_LTEXT->MT_LTEXT_DB ).
      ENDIF.
    ENDLOOP.
  ENDIF.
ENDFORM.

*&---------------------------------------------------------------------*
*& Form PREPARE_ITEM_DETAIL
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&  CS_ITEM_DETAIL    --> /DBE/S_POS
*&---------------------------------------------------------------------*
FORM PREPARE_ITEM_DETAIL USING CS_ITEM_DETAIL TYPE /DBE/S_POS.

  DATA: LT_ITCATV           TYPE TABLE OF /DBE/C_ITCATV,
        LS_ITCAT            LIKE LINE OF LT_ITCATV,
        LV_ITCAT            LIKE CS_ITEM_DETAIL-ITCAT,
        LT_FIRMA            TYPE TABLE OF /DBE/P_MATERIAL_FIRMA,
        LT_LAGER            TYPE TABLE OF /DBE/P_MATERIAL_LAGER,
        IV_SPART            TYPE /DBE/VBAK_COM-SPART,
        LV_INIT_ITEM        TYPE FLAG VALUE ABAP_FALSE,
        LS_ITEM_DETAIL      TYPE /DBE/S_POS,
        LO_ORD_PRICING      TYPE REF TO /DBE/CL_ORD_PRICING,
        LT_INSTANCE_PRICING TYPE /DBE/INSTANCE_PRICING_T,
        LS_VBAP             TYPE /DBE/VBAP_COM,
        LS_VBAK             TYPE /DBE/VBAK_COM,
        LV_FIRST_INITIAL    TYPE BOOLEAN,
        LO_ORD_CUSTOMIZING  TYPE REF TO /DBE/CL_ORD_CUSTOMIZING.

* get customizing flowerpot
  LO_ORD_CUSTOMIZING ?= GO_ORDER->OBJECT_GET(
    IV_CLASSNAME = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME
    IV_KEY       = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_KEY ).
  IF LO_ORD_CUSTOMIZING IS NOT BOUND.
    MESSAGE X030(/DBE/OE) WITH /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME.
  ENDIF.

*--> clear selected flag
  CALL METHOD GO_ORDER->RESET_EXT_SLCTD
    EXPORTING
      IV_TABNAME      = 'MT_VBAP_COM'
    EXCEPTIONS
      PARAMETER_ERROR = 1
      OTHERS          = 2.
  IF SY-SUBRC <> 0.
    MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
               WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
  ENDIF.

*--> initialize structure CS_ITEM_DETAIL with order-header data
*    (first call of item detail screen)
  IF CS_ITEM_DETAIL-AUFART IS INITIAL.
    LV_ITCAT = CS_ITEM_DETAIL-ITCAT.
    CLEAR CS_ITEM_DETAIL.
    MOVE-CORRESPONDING GO_ORDER->MS_VBAK_COM TO CS_ITEM_DETAIL.
    CLEAR CS_ITEM_DETAIL-NETWR.
    CLEAR CS_ITEM_DETAIL-VGUID.                             "N.2254274
    CS_ITEM_DETAIL-ITCAT = LV_ITCAT.

    IF CS_ITEM_DETAIL-ITCAT IS NOT INITIAL.

*       --> the item category ITCAT has been changed; now the corresponding
*        new technical item category PSTYV will be determined.
      CALL FUNCTION '/DBE/ORD_DB_READ_ITCAT'
        EXPORTING
          IV_ITCAT                = CS_ITEM_DETAIL-ITCAT
        IMPORTING
          ES_ITCAT                = LS_ITCAT
        EXCEPTIONS
          ITEM_CATAGORY_NOT_FOUND = 1
          OTHERS                  = 2.

      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

      CS_ITEM_DETAIL-PSTYV   = LS_ITCAT-PSTYV.
      CS_ITEM_DETAIL-PSTYLE = LS_ITCAT-PSTYLE.
    ENDIF.
  ENDIF.

*--> if posnr is initial... get next posnr
  IF CS_ITEM_DETAIL-POSNR IS INITIAL.
    LV_INIT_ITEM = ABAP_TRUE.
    CS_ITEM_DETAIL-POSNR = GO_ORDER->GET_NEXT_POSNR( ).
  ENDIF.

*--> initialize the item category; the item category could be initial
*    at the first screen call when no initial item category in the
*    screen control customizing was maintained
  IF CS_ITEM_DETAIL-ITCAT IS INITIAL.
    CALL FUNCTION '/DBE/ORD_DB_READ_VALID_ITCAT'
      EXPORTING
        IV_AUFART               = GO_ORDER->MS_VBAK_COM-AUFART
        IS_VBAK                 = GO_ORDER->MS_VBAK_COM
      TABLES
        ET_ITCATV               = LT_ITCATV
      EXCEPTIONS
        ITEM_CATAGORY_NOT_FOUND = 1
        OTHERS                  = 2.
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

    READ TABLE LT_ITCATV INTO LS_ITCAT INDEX 1.
    CS_ITEM_DETAIL-PSTYV = LS_ITCAT-PSTYV.
    CS_ITEM_DETAIL-ITCAT = LS_ITCAT-ITCAT.

*   fill Purchase Requisition Document Type (BSART)
    CS_ITEM_DETAIL-BSART = LS_ITCAT-BSART.
  ELSEIF CS_ITEM_DETAIL-BSART IS INITIAL.
    CALL FUNCTION '/DBE/ORD_DB_READ_VALID_ITCAT'
      EXPORTING
        IV_AUFART               = GO_ORDER->MS_VBAK_COM-AUFART
        IS_VBAK                 = GO_ORDER->MS_VBAK_COM
      TABLES
        ET_ITCATV               = LT_ITCATV
      EXCEPTIONS
        ITEM_CATAGORY_NOT_FOUND = 1
        OTHERS                  = 2.
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

*   determine purchase order type based on item category N:1950210
    READ TABLE LT_ITCATV INTO LS_ITCAT WITH KEY ITCAT = CS_ITEM_DETAIL-ITCAT.

*   fill Purchase Requisition Document Type (BSART)
    CS_ITEM_DETAIL-BSART  = LS_ITCAT-BSART.
  ENDIF.

* for external service with PO update load default purchase group N:1735953
  TRY.
      IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_EXT_SERVICE_WITH_PO( CS_ITEM_DETAIL-ITCAT ) = ABAP_TRUE.
        IF CS_ITEM_DETAIL-EKGRP IS INITIAL AND CS_ITEM_DETAIL-MATNR18 IS NOT INITIAL.
          CALL FUNCTION '/DBE/P_MAT_GET_PLANT_DATA'
            EXPORTING
              I_MATNR = CS_ITEM_DETAIL-MATNR18
              I_PLANT = CS_ITEM_DETAIL-WERKS
            IMPORTING
              E_EKGRP = CS_ITEM_DETAIL-EKGRP.
        ENDIF.
      ENDIF.
    CATCH /DBE/CX_ORD_INVALID_ITEM_CAT.
      MESSAGE E373(/DBE/COMMON) WITH CS_ITEM_DETAIL-ITCAT.
  ENDTRY.

* Screen text modification for options.
  TRY.
      IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE_ACCESSORIES( CS_ITEM_DETAIL-ITCAT ) EQ ABAP_TRUE OR
         LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL_ACCESSORIES( CS_ITEM_DETAIL-ITCAT )   EQ ABAP_TRUE.
        CS_ITEM_DETAIL-OPCLASS = 'A'. " Accessories
      ELSEIF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE( CS_ITEM_DETAIL-ITCAT ) EQ ABAP_TRUE OR
             LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL( CS_ITEM_DETAIL-ITCAT )   EQ ABAP_TRUE.
      ENDIF.
    CATCH /DBE/CX_ORD_INVALID_ITEM_CAT.
      MESSAGE E373(/DBE/COMMON) WITH CS_ITEM_DETAIL-ITCAT.
  ENDTRY.

  IF GO_ORDER->MS_VBAK_COM-ENGINE = 'FO'.
    "fill job number in case of fleet vehicle and model
    READ TABLE GO_ORDER->MT_VBAP_COM TRANSPORTING NO FIELDS WITH KEY POSNR = CS_ITEM_DETAIL-POSNR.
    IF SY-SUBRC <> 0.
      "it's a new item
      TRY.
          IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE( CS_ITEM_DETAIL-ITCAT ) = ABAP_TRUE OR
             LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL( CS_ITEM_DETAIL-ITCAT )   = ABAP_TRUE.
            IF CS_ITEM_DETAIL-JOBS IS INITIAL OR
               CS_ITEM_DETAIL-JOBS = '0'      OR
               CS_ITEM_DETAIL-JOBS = '000000'.
              CS_ITEM_DETAIL-JOBS = GO_ORDER->GET_NEXT_JOBNR( ).
            ELSE.
              READ TABLE GO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
              IF SY-SUBRC <> 0.
                CS_ITEM_DETAIL-JOBS = GO_ORDER->GET_NEXT_JOBNR( ).
              ENDIF.
            ENDIF.
          ELSE.
            IF NOT ( CS_ITEM_DETAIL-JOBS IS INITIAL OR
                     CS_ITEM_DETAIL-JOBS = '0'      OR
                     CS_ITEM_DETAIL-JOBS = '000000').
              "check if job exist otherwise delete
              READ TABLE GO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
              IF SY-SUBRC <> 0.
                CLEAR CS_ITEM_DETAIL-JOBS.
              ENDIF.
            ENDIF.
          ENDIF.
        CATCH /DBE/CX_ORD_INVALID_ITEM_CAT.
      ENDTRY.
    ENDIF.
  ENDIF.

*--> save details from formerly processed item
  MOVE-CORRESPONDING CS_ITEM_DETAIL TO LS_ITEM_DETAIL.

*   Initialize & fill pricing reference fields _k1 & _k2
*   Get pricing flowerpot
  LO_ORD_PRICING ?= GO_ORDER->OBJECT_GET(
    IV_CLASSNAME = /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME
    IV_KEY       = /DBE/CL_ORD_PRICING=>CV_OBJECT_KEY
  ).
  IF LO_ORD_PRICING IS NOT BOUND.
    MESSAGE A030(/DBE/OE) WITH /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME.
  ENDIF.

  LT_INSTANCE_PRICING  = LO_ORD_PRICING->INSTANCE_GET_ALL( ).

  MOVE-CORRESPONDING CS_ITEM_DETAIL TO LS_VBAP.
  LS_VBAK = GO_ORDER->MS_VBAK_COM.

  CALL FUNCTION '/DBE/MAP_KOMV_TO_COND_FIELDS'
    EXPORTING
      IT_INSTANCE_PRICING = LT_INSTANCE_PRICING
    CHANGING
      CS_VBAK             = LS_VBAK
      CS_VBAP             = LS_VBAP.

  CS_ITEM_DETAIL = LS_VBAP.


ENDFORM.
*&---------------------------------------------------------------------*
*& Form CALL_ORDER_ENGINE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&  IV_EVENT     --> /DBE/OE_EVENT
*&  IV_NO_COMMIT --> ABAP_BOOL
*&---------------------------------------------------------------------*
FORM CALL_ORDER_ENGINE  USING    IV_EVENT TYPE /DBE/OE_EVENT
                          IV_NO_COMMIT TYPE ABAP_BOOL.

  DATA:
    LV_NO_CLONE        LIKE GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE,
    LV_RECURSION_DEPTH LIKE GO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH,
    LV_DIALOG          LIKE GO_ORDER->MS_DIALOG_CONTROL-DIALOG,
    LS_BAPIRET         TYPE BAPIRET2,
    LT_BAPIRET         TYPE BAPIRET2_T,
    LV_ERROR           TYPE ABAP_BOOL.

************************************************************************
* Remember old values
************************************************************************
  LV_RECURSION_DEPTH = GO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH.
  LV_NO_CLONE        = GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE.
  LV_DIALOG          = GO_ORDER->MS_DIALOG_CONTROL-DIALOG.

  DATA(LV_NO_COMMIT) = GO_ORDER->MS_OE_CONTROL-NO_COMMIT.
  DATA(LV_DIALOG_NO_COMMIT) = GO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT.

************************************************************************
* Set the action specific settings
************************************************************************
  IF IV_EVENT = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW.
    GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE = ABAP_TRUE.
  ENDIF.
  GO_ORDER->MS_DIALOG_CONTROL-DIALOG = ABAP_FALSE.

  GO_ORDER->MS_OE_CONTROL-NO_COMMIT = IV_NO_COMMIT.
  GO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT = IV_NO_COMMIT.
************************************************************************
* Call the order engine
************************************************************************
  GO_ORDER->BAL_TMP_REFRESH( ).

  CALL FUNCTION '/DBE/OE_MAIN_CONTROL'
    EXPORTING
      IV_EVENT         = IV_EVENT
      IO_ORDER         = GO_ORDER
    EXCEPTIONS
      INTERNAL_ERROR   = 1
      NOTHING_SELECTED = 2
      ACTION_ERROR     = 3
      OTHERS           = 4.
  IF SY-SUBRC <> 0.
    LV_ERROR = ABAP_TRUE.
  ENDIF.

*    IF sy-msgty IS NOT INITIAL AND
*       sy-msgid IS NOT INITIAL.
*      CALL FUNCTION 'BALW_BAPIRETURN_GET2'
*        EXPORTING
*          type   = sy-msgty
*          cl     = sy-msgid
*          number = sy-msgno
*          par1   = sy-msgv1
*          par2   = sy-msgv2
*          par3   = sy-msgv3
*          par4   = sy-msgv4
*        IMPORTING
*          return = ls_bapiret.
*    ENDIF.
  LT_BAPIRET[] = GO_ORDER->BAL_EXPORT( ).
  IF LS_BAPIRET-ID IS NOT INITIAL.
    INSERT LS_BAPIRET INTO LT_BAPIRET[] INDEX 1.
  ENDIF.

************************************************************************
* Set back the previous values
* set back the recursion depth. Unfortunatelly /DBE/ORD_INT_ORDER_ENGINE_CALL resets it
************************************************************************
  GO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH = LV_RECURSION_DEPTH.
  GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE    = LV_NO_CLONE.
  GO_ORDER->MS_DIALOG_CONTROL-DIALOG      = LV_DIALOG.

  GO_ORDER->MS_OE_CONTROL-NO_COMMIT       = LV_NO_COMMIT.
  GO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT   = LV_DIALOG_NO_COMMIT.

************************************************************************
* Do the clean up
* in some scenarios the positions remail in the Item Detail (e.g. using Rejected Jobs).
* This blocks the further usage of the order
************************************************************************
  CLEAR GO_ORDER->MT_ITEM_DETAIL[].
  CLEAR GO_ORDER->MT_JOB_DETAIL[].
  CLEAR GO_ORDER->MT_TASK_DETAIL[].
  GO_ORDER->BAL_TMP_REFRESH( ).

************************************************************************
* Raise the exception if the error occured
************************************************************************

*    MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET[] ).

  IF LV_ERROR = ABAP_TRUE.
    RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
  ENDIF.

ENDFORM.
