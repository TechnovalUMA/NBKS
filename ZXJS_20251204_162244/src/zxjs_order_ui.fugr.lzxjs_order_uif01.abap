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
                                  ( NAME = 'orderId'      VALUE = COND #(
                                                                          WHEN SY-UCOMM = 'XJS_JOB_VIEW_WEB' THEN |{ ORDER_NUMBER ALPHA = OUT }|
                                                                          WHEN SY-UCOMM = 'XJS_JOB_UNLINK'   THEN |{ ORDER_NUMBER ALPHA = OUT }|
                                                                          WHEN SY-UCOMM = 'XJS_JOB_ARCHIVE'  THEN |{ ORDER_NUMBER ALPHA = OUT }|
                                                                          WHEN SY-UCOMM = 'XJS_JOB_CANCEL'   THEN |{ ORDER_NUMBER ALPHA = OUT }|
                                                                          WHEN SY-UCOMM = 'XJS_JOB_DELETE'   THEN |{ ORDER_NUMBER ALPHA = OUT }|
                                                                          ELSE ''
                                                                        )
                                  )
                                  ( NAME = 'finOrVin'      VALUE = COND #(
                                                                          WHEN SY-UCOMM = 'XJS_JOB_LINK'     THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          WHEN SY-UCOMM = 'ORD_SAVE'         THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          WHEN SY-UCOMM = 'CHANGE'           THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          WHEN SY-UCOMM = '&ONT'             THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          WHEN SY-UCOMM = 'XJS_JOB_UNLINK'   THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          WHEN SY-UCOMM = 'XJS_JOB_ARCHIVE'  THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          WHEN SY-UCOMM = 'XJS_JOB_CANCEL'   THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          WHEN SY-UCOMM = 'XJS_JOB_DELETE'   THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                          ELSE ''
                                                                        )
                                  )
*                                 A job with job type XJS4DMS is linked to a DMS Order in a Dealer Management System using the XJS4DMS interface.
*                                 A job with job type PROCESS is linked to a DMS Order in a Dealer Management System using the DMS1.4/2.4 interface
*                                 Otherwise the job type is UNLINKED_JOB only visible in XENTRY Portal.
*                                 Valid values: PROCESS, XJS4DMS, UNLINKED_JOB
                                  ( NAME = 'jobType'      VALUE = COND #(
                                                                          WHEN SY-UCOMM = 'XJS_JOB_VIEW_WEB' THEN 'XJS4DMS'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_LINK'     OR
                                                                               SY-UCOMM = 'ORD_SAVE'         OR
                                                                               SY-UCOMM = '&ONT'             OR
                                                                               SY-UCOMM = 'CHANGE'           THEN 'UNLINKED_JOB'
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_UNLINK'   THEN 'UNLINKED_JOB, XJS4DMS'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_ARCHIVE'  THEN 'XJS4DMS'
                                                                          WHEN SY-UCOMM = 'XJS_JOB_CANCEL'   THEN 'XJS4DMS'
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_DELETE'   THEN 'XJS4DMS'
*                                                                          WHEN SY-UCOMM = 'XJS_JOB_DELETE'   THEN 'UNLINKED_JOB'
                                                                        )
                                  )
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
                             (
                               READ               = ICON_EXECUTE_OBJECT
                               XJS_ID             = CONDENSE( LINE-IDENTIFIER )
                               JOB_TYPE           = CONDENSE( LINE-JOBTYPE )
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

    ORDER_NUMBER = |{ ORDER_NUMBER ALPHA = OUT }|.

    CASE SY-UCOMM.
      WHEN 'XJS_JOB_LINK'
        OR 'ORD_SAVE'
        OR 'CHANGE'
        OR '&ONT'.
        DELETE LT_ALV_2100 WHERE VSS_ORDER_ID IS NOT INITIAL.
        DELETE LT_ALV_2100 WHERE JOB_STATE EQ 'CANCELED'.
        DELETE LT_ALV_2100 WHERE JOB_STATE EQ 'ARCHIVED'.
        DELETE LT_ALV_2100 WHERE VIN       NE GO_ORDER->MS_VBAK_COM-VHVIN.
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
  ELSE.
    IF LINE_EXISTS( T_SYSTEM_MAP[ IS_DEFAULT = 'X' ] ).
      S_SYSTEM_MAP = T_SYSTEM_MAP[ IS_DEFAULT = 'X' ].
    ELSEIF LINE_EXISTS( T_SYSTEM_MAP[ IS_DEFAULT = ' ' ] ).
      S_SYSTEM_MAP = T_SYSTEM_MAP[ IS_DEFAULT = ' ' ].
    ENDIF.

    SELECT
      FROM ZXJS_JOB_TYPE
    FIELDS *
     WHERE COMPANY_CODE = @GO_ORDER->MS_VBAK_COM-BUKRS_VF
       AND SERVER       = @S_SYSTEM_MAP-SERVER
      INTO CORRESPONDING FIELDS OF TABLE @MT_JOB_TYPE.

    MR_CC_JOB_TYPE = VALUE #( FOR LINE IN MT_JOB_TYPE
                              WHERE ( XJS_TYPE = 'CC' )
                              ( SIGN = 'I' OPTION = 'EQ' LOW = LINE-JOB_TYPE )
    ).

    MR_SM_JOB_TYPE = VALUE #( FOR LINE IN MT_JOB_TYPE
                              WHERE ( XJS_TYPE = 'SM' )
                              ( SIGN = 'I' OPTION = 'EQ' LOW = LINE-JOB_TYPE  )
    ).
  ENDIF.

  MO_LOG = /DBME/CMA_CL_X_LOG=>CREATE( ).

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
    REFRESH:
             GO_ORDER->MT_JOB_DETAIL,
             GO_ORDER->MT_ITEM_DETAIL.

    LOOP AT GO_ORDER->MT_VBAP_COM INTO DATA(LS_VBAP_COM).
      APPEND VALUE #( BASE LS_VBAP_COM

                             CHGND               = 'U'
                             SLCTD               = 'X'
                             SLCTD_EXT           = 'X'

                             ZZ_CC_IDENTIFIER    = ''
                             ZZ_ITEM_IDENTIFIER  = ''
                             ZZ_ITEM_ETAG        = ''
                             ZZ_ITEM_ORIGIN      = ''
                             ZZ_ITEM_DMS_ORIGIN  = ''
                             ZZ_ITEM_IS_CRITICAL = ''
      ) TO GO_ORDER->MT_ITEM_DETAIL.
      GO_ORDER->ITEM_CHANGE( ).
    ENDLOOP.

    LOOP AT GO_ORDER->MT_JOB_COM INTO DATA(LS_JOB_COM).
      APPEND VALUE #( BASE LS_JOB_COM

                            CHGND               = 'U'
                            SLCTD               = 'X'
                            SLCTD_EXT           = 'X'

                            ZZ_CC_IDENTIFIER    = ''
                            ZZ_CC_ETAG          = ''
                            ZZ_CC_TYPE          = ''
                            ZZ_CC_ORIGIN        = ''
                            ZZ_SM_SELECTED      = ''
                            ZZ_TERMINATION_DATE = ''
                            ZZ_RETENTION_TIME   = ''
      ) TO GO_ORDER->MT_JOB_DETAIL.
      GO_ORDER->JOB_CHANGE( ).
    ENDLOOP.

    GO_ORDER->MS_HEADER_DETAIL = GO_ORDER->MS_VBAK_COM.
    GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_HEADER_DETAIL
                                          CHGND             = 'U'
                                          SLCTD             = 'X'
                                          ZZ_JOB_IDENTIFIER = ''
                                          ZZ_JOB_ETAG       = ''
                                          ZZ_JOB_ORIGIN     = ''
    ).
    GO_ORDER->HEADER_CHANGE( ).
    PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ABAP_TRUE.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form SET_XENTRY_DATA_FOR_ORDER
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> CREATE_RESPONSE_SUCCESS
*&---------------------------------------------------------------------*
FORM SET_XENTRY_DATA_FOR_ORDER  USING CREATE_RESPONSE_SUCCESS TYPE ZXJST_T_JOB_POST_ENR_RES.

  " HEADER
  GO_ORDER->MS_HEADER_DETAIL = GO_ORDER->MS_VBAK_COM.
  GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_HEADER_DETAIL
                                        ZZ_JOB_IDENTIFIER = CREATE_RESPONSE_SUCCESS-JOB-IDENTIFIER
                                        ZZ_JOB_ETAG       = REPLACE( VAL = CREATE_RESPONSE_SUCCESS-JOB-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                        ZZ_JOB_ORIGIN     = CREATE_RESPONSE_SUCCESS-JOB-INITIATOR
                                      ).
  GO_ORDER->HEADER_CHANGE( ).

  DATA: ITEM          TYPE /DBE/S_POS,
        JOB           TYPE /DBE/JOB_COM,

        SM            TYPE ZXJST_T_SM_RBI_RES,
        SMP           TYPE ZXJST_T_SM_RBI_RES_SMP,
        PARENT_JOBNR  TYPE /DBE/JOBNR,

        JOBNR         TYPE /DBE/JOBNR,
        CC_IDENTIFIER TYPE STRING,
        OPERATION     TYPE ZXJST_T_OPERATION_RBI_RES,
        PART          TYPE ZXJST_T_PARTS_RBI_RES.

  LO_XJS_SERVICE_MEASURES = ZCL_XJS_SERVICE_MEASURES=>GET_INSTANCE( ).
  LO_XJS_OPERATIONS       = ZCL_XJS_OPERATIONS=>GET_INSTANCE( ).
  LO_XJS_PARTS            = ZCL_XJS_PARTS=>GET_INSTANCE( ).

  " ADD SERVICE MEASURE TO THE NEWLY CREATED ORDER IF IT EXISTS
  LOOP AT CREATE_RESPONSE_SUCCESS-JOB-SERVICEMEASURES INTO SM.

    " IN THIS CASE, SM AND ALL IT'S ITEMS (PARTS/OPERATIONS) ARE NEW ADDITIONS TO THE VSS ORDER
    PERFORM PREPARE_JOB_FROM_SM USING JOB
                                      SM
                                      SMP
                                      PARENT_JOBNR
                             CHANGING JOB.
    APPEND JOB TO GO_ORDER->MT_JOB_DETAIL.
    " Inserted Job at the moment of sync was changed, update corresponding XJS CC
    LO_XJS_SERVICE_MEASURES->UPDATE_SERVICE_MEASURE(
      EXPORTING
        COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
        SERVER           = S_SYSTEM_MAP-SERVER
        IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
        REQUEST_BODY     = ZCL_XJS_SERVICE_MEASURES=>UPDATE_JOB2SM( JOB = JOB )
      IMPORTING
        RESPONSE_SUCCESS = DATA(UPDT_SM_RESPONSE_SUCCESS)
        RESPONSE_ERROR   = DATA(UPDT_SM_RESPONSE_ERROR)
    ).
    IF UPDT_SM_RESPONSE_SUCCESS IS NOT INITIAL.
      REFRESH GO_ORDER->MT_JOB_DETAIL.
      APPEND VALUE #( BASE JOB

                      CHGND               = 'U'
                      SLCTD               = 'X'
                      SLCTD_EXT           = 'X'

                      ZZ_CC_IDENTIFIER    = UPDT_SM_RESPONSE_SUCCESS-IDENTIFIER
                      ZZ_CC_ETAG          = REPLACE( VAL = UPDT_SM_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                      ZZ_SM_STATE         = UPDT_SM_RESPONSE_SUCCESS-STATE

      ) TO GO_ORDER->MT_JOB_DETAIL.
      GO_ORDER->JOB_CHANGE( ).
    ELSE.
*      " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
*      ROLLBACK( ERROR_RESPONSE = UPDT_SM_RESPONSE_ERROR ).
    ENDIF.

*        " NEW SERVICE PACKAGE, ONLY TAKE IT'S ITEMS UNDER THE SM JOB
*        IF SM-SERVICEMEASUREPACKAGE IS NOT INITIAL.
*          " NEW SERVICE PACKAGE OPERATION
*          LOOP AT SM-SERVICEMEASUREPACKAGE-OPERATIONS INTO DATA(SMP_OPERATION).
*            CLEAR ITEM.
*            " PREPARE NEW ITEM
*            ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
*                                 CC_IDENTIFIER = SM-IDENTIFIER " SERVICE MEASURE PACKAGE DOES NOT HAVE IDENTIFIER SO FILL IN SERVICE MEASURE IDENTIFIER
*                                 OPERATION     = SMP_OPERATION ).
*            APPEND VALUE #( BASE ITEM
*                            CHGND              = 'I'
*                            ZZ_ITEM_IS_FROM_SP = ABAP_TRUE ) TO MT_ITEM_DETAIL_INS.
*            GO_ORDER->ITEM_CHANGE( ).
*          ENDLOOP.
*
*          " NEW SERVICE PACKAGE PART
*          LOOP AT SM-SERVICEMEASUREPACKAGE-PARTS INTO DATA(SMP_PART).
*            CLEAR ITEM.
*            " PREPARE NEW ITEM
*            ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
*                                 CC_IDENTIFIER = SM-IDENTIFIER " SERVICE MEASURE PACKAGE DOES NOT HAVE IDENTIFIER SO FILL IN SERVICE MEASURE IDENTIFIER
*                                 PART          = SMP_PART ).
*            APPEND VALUE #( BASE ITEM
*                            CHGND              = 'I'
*                            ZZ_ITEM_IS_FROM_SP = ABAP_TRUE  ) TO MT_ITEM_DETAIL_INS.
*            GO_ORDER->ITEM_CHANGE( ).
*          ENDLOOP.
*
*        ENDIF.


*        " NEW SERVICE PACKAGE TREAT IT AS A NEW JOB
*        IF SM-SERVICEMEASUREPACKAGE IS NOT INITIAL.
*          CLEAR JOB2SMP.
*          " IN THIS CASE, CC AND ALL IT'S ITEMS (PARTS/OPERATIONS) ARE NEW ADDITIONS TO THE VSS ORDER
*          JOB2SMP = PREPARE_JOB_FROM_SM( SMP = SM-SERVICEMEASUREPACKAGE PARENT_JOBNR = JOB-JOBNR ).
*          APPEND JOB2SMP TO MT_JOB_DETAIL_INS.

*
*          " NEW SERVICE PACKAGE OPERATION
*          LOOP AT SM-SERVICEMEASUREPACKAGE-OPERATIONS INTO DATA(SP_OPERATION).
*            CLEAR ITEM.
*            " PREPARE NEW ITEM
*            ITEM = PREPARE_ITEM( JOBNR         = JOB2SMP-JOBNR
**                                 CC_IDENTIFIER = SM-IDENTIFIER " SERVICE MEASURE PACKAGE DOES NOT HAVE IDENTIFIER SO FILL IN SERVICE MEASURE IDENTIFIER
*                                 CC_IDENTIFIER = SM-SERVICEMEASUREPACKAGE-NUMBER
*                                 OPERATION     = SP_OPERATION ).
*            APPEND VALUE #( BASE ITEM
*                            CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.
*            GO_ORDER->ITEM_CHANGE( ).
*
*          ENDLOOP.
*
*          " NEW SERVICE PACKAGE PART
*          LOOP AT SM-SERVICEMEASUREPACKAGE-PARTS INTO DATA(SP_PART).
*            CLEAR ITEM.
*            " PREPARE NEW ITEM
*            ITEM = PREPARE_ITEM( JOBNR         = JOB2SMP-JOBNR
**                                 CC_IDENTIFIER = SM-IDENTIFIER " SERVICE MEASURE PACKAGE DOES NOT HAVE IDENTIFIER SO FILL IN SERVICE MEASURE IDENTIFIER
*                                 CC_IDENTIFIER = SM-SERVICEMEASUREPACKAGE-NUMBER
*                                 PART          = SP_PART ).
*            APPEND VALUE #( BASE ITEM
*                            CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.
*            GO_ORDER->ITEM_CHANGE( ).
*          ENDLOOP.
*
*        ENDIF.

    " NEW OPERATION
    LOOP AT SM-OPERATIONS INTO DATA(SM_OPERATION).
      CLEAR ITEM.
      " PREPARE NEW ITEM
      PERFORM PREPARE_ITEM USING ITEM
                                 JOB-JOBNR
                                 SM-IDENTIFIER
                                 SM_OPERATION
                                 PART
                        CHANGING ITEM.

*      ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
*                           CC_IDENTIFIER = SM-IDENTIFIER
*                           OPERATION     = SM_OPERATION ).
      APPEND VALUE #( BASE ITEM
                      CHGND  = 'I' ) TO GO_ORDER->MT_ITEM_DETAIL.
      LO_XJS_OPERATIONS->UPDATE_OPERATION(
        EXPORTING
          COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
          SERVER           = S_SYSTEM_MAP-SERVER
          IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
          REQUEST_BODY     = ZCL_XJS_OPERATIONS=>UPDATE_ITEM2OPERATION( ITEM = CORRESPONDING #( ITEM ) )
        IMPORTING
          RESPONSE_SUCCESS = DATA(UPDT_OPER_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(UPDT_OPER_RESPONSE_ERROR)
      ).
      IF UPDT_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
        " UPDATE ITEM WITH XENTRY DETAILS
        REFRESH GO_ORDER->MT_ITEM_DETAIL.
        APPEND VALUE #( BASE ITEM

                        CHGND              = 'U'
                        SLCTD              = 'X'
                        SLCTD_EXT          = 'X'

                        ZZ_ITEM_ETAG       = REPLACE( VAL = UPDT_OPER_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                        ZZ_ITEM_ORIGIN     = UPDT_OPER_RESPONSE_SUCCESS-ORIGIN
                        ZZ_ITEM_DMS_ORIGIN = UPDT_OPER_RESPONSE_SUCCESS-DMSORIGIN
        ) TO GO_ORDER->MT_ITEM_DETAIL.
        GO_ORDER->ITEM_CHANGE( ).
      ELSE.
      ENDIF.
    ENDLOOP.

    " NEW PART
    LOOP AT SM-PARTS INTO DATA(SM_PART).
      CLEAR ITEM.
      " PREPARE NEW ITEM
      PERFORM PREPARE_ITEM USING ITEM
                                 JOB-JOBNR
                                 SM-IDENTIFIER
                                 OPERATION
                                 SM_PART
                        CHANGING ITEM.

*      ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
*                           CC_IDENTIFIER = SM-IDENTIFIER
*                           PART          = SM_PART ).

      APPEND VALUE #( BASE ITEM
                      CHGND  = 'I' ) TO GO_ORDER->MT_ITEM_DETAIL.
      LO_XJS_PARTS->UPDATE_PARTS(
        EXPORTING
          COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
          SERVER           = S_SYSTEM_MAP-SERVER
          IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
          REQUEST_BODY     = ZCL_XJS_PARTS=>UPDATE_ITEM2PART( ITEM = CORRESPONDING #( ITEM ) )
        IMPORTING
          RESPONSE_SUCCESS = DATA(UPDT_PART_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(UPDT_PART_RESPONSE_ERROR)
      ).
      IF UPDT_PART_RESPONSE_SUCCESS IS NOT INITIAL.
        " UPDATE ITEM WITH XENTRY DETAILS
        REFRESH GO_ORDER->MT_ITEM_DETAIL.
        APPEND VALUE #( BASE ITEM

                        CHGND              = 'U'
                        SLCTD              = 'X'
                        SLCTD_EXT          = 'X'

                        ZZ_ITEM_ETAG       = REPLACE( VAL = UPDT_PART_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                        ZZ_ITEM_ORIGIN     = UPDT_PART_RESPONSE_SUCCESS-ORIGIN
                        ZZ_ITEM_DMS_ORIGIN = UPDT_PART_RESPONSE_SUCCESS-DMSORIGIN
        ) TO GO_ORDER->MT_ITEM_DETAIL.
        GO_ORDER->ITEM_CHANGE( ).
      ELSE.
      ENDIF.
    ENDLOOP.

  ENDLOOP.


  " JOBS
  CLEAR JOB.
  LOOP AT GO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000'.

    IF LINE_EXISTS( CREATE_RESPONSE_SUCCESS-JOB-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
      DATA(CC) = CREATE_RESPONSE_SUCCESS-JOB-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].
      JOB = VALUE #( BASE JOB
                     CHGND               = 'U'
                     SLCTD               = 'X'
                     SLCTD_EXT           = 'X'

                     ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                     ZZ_CC_ETAG          = REPLACE( VAL = CC-ETAG PCRE = '"' WITH = '' OCC = 0 )
                     ZZ_CC_TYPE          = COND #( WHEN CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                   WHEN CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                   WHEN CC-TYPE = 'COMPLAINT'        THEN '3'
                                                   WHEN CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                  )
                     ZZ_CC_ORIGIN        = CC-ORIGIN
                     ZZ_SM_SELECTED      = ''
                     ZZ_TERMINATION_DATE = ''
                     ZZ_RETENTION_TIME   = ''
                   ).
      APPEND JOB TO GO_ORDER->MT_JOB_DETAIL.
      GO_ORDER->JOB_CHANGE( ).

      " ITEMS
      LOOP AT CC-OPERATIONS INTO DATA(CC_OPERATION).
        IF LINE_EXISTS( GO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_OPERATION-DMSEXTERNALID ] ).
          DATA(ITEM_O) = GO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_OPERATION-DMSEXTERNALID ].

          ITEM_O = VALUE #( BASE ITEM_O
                            CHGND               = 'U'
                            SLCTD               = 'X'
                            SLCTD_EXT           = 'X'

                            ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                            ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                            ZZ_ITEM_ETAG        = REPLACE( VAL = CC_OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                            ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN
          ).

          APPEND ITEM_O TO GO_ORDER->MT_ITEM_DETAIL.
          GO_ORDER->ITEM_CHANGE( ).
        ENDIF.
      ENDLOOP.

      LOOP AT CC-PARTS INTO DATA(CC_PART).
        IF LINE_EXISTS( GO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_PART-DMSEXTERNALID ] ).
          DATA(ITEM_P) = GO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_PART-DMSEXTERNALID ].

          ITEM_P = VALUE #( BASE ITEM_P
                            CHGND               = 'U'
                            SLCTD               = 'X'
                            SLCTD_EXT           = 'X'

                            ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                            ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                            ZZ_ITEM_ETAG        = REPLACE( VAL = CC_PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                            ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                            ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL = 'X' THEN 'X' ELSE '' )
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
*    CS_ITEM_DETAIL-POSNR = GO_ORDER->GET_NEXT_POSNR( ).

    DATA:
      LV_INDEX    TYPE SYTABIX,
      LV_POSNR_DB LIKE CS_ITEM_DETAIL-POSNR.
    FIELD-SYMBOLS:
      <ITEM_DETAIL> LIKE LINE OF GO_ORDER->MT_ITEM_DETAIL,
      <VBAP_COM>    LIKE LINE OF GO_ORDER->MT_VBAP_COM,
      <VBAP_DB>     LIKE LINE OF GO_ORDER->MT_VBAP_DB.

    CLEAR CS_ITEM_DETAIL-POSNR.

    "get next item no. from COM
    LV_INDEX = LINES( GO_ORDER->MT_VBAP_COM ).
    IF LV_INDEX > 0.
      READ TABLE GO_ORDER->MT_VBAP_COM ASSIGNING <VBAP_COM> INDEX LV_INDEX.
      IF SY-SUBRC <> 0.
        MESSAGE X016(/DBE/ORDER) WITH 'GET_NEXT_POSNR' '' '' ''.
      ENDIF.
      CS_ITEM_DETAIL-POSNR = <VBAP_COM>-POSNR.
    ELSE.
      CS_ITEM_DETAIL-POSNR = '000000'.
    ENDIF.

    "get next item no. from DB
    DATA(LT_VBAP_DB) = CORRESPONDING /DBE/VBAP_COM_TT( GO_ORDER->MT_VBAP_DB ).
    DELETE LT_VBAP_DB WHERE CHGND = 'D'.
    SORT LT_VBAP_DB ASCENDING BY POSNR.

    LV_INDEX = LINES( LT_VBAP_DB ).
*      LV_INDEX = LINES( GO_ORDER->MT_VBAP_DB ).

    IF LV_INDEX > 0.
      READ TABLE MT_VBAP_DB ASSIGNING <VBAP_DB> INDEX LV_INDEX.
      IF SY-SUBRC <> 0.
        MESSAGE X016(/DBE/ORDER) WITH 'GET_NEXT_POSNR' '' '' ''.
      ENDIF.
      LV_POSNR_DB = <VBAP_DB>-POSNR.
    ENDIF.

    IF LV_POSNR_DB > CS_ITEM_DETAIL-POSNR.
      CS_ITEM_DETAIL-POSNR = LV_POSNR_DB.
    ENDIF.

    "get next item no. from DETAIL. In Webdynpro it is possible to
    "create more items at the same time.
    LV_INDEX = LINES( GO_ORDER->MT_ITEM_DETAIL ).
    IF LV_INDEX > 0.
      READ TABLE GO_ORDER->MT_ITEM_DETAIL ASSIGNING <ITEM_DETAIL> INDEX LV_INDEX.
      IF SY-SUBRC <> 0.
        MESSAGE X016(/DBE/ORDER) WITH 'GET_NEXT_POSNR' '' '' ''.
      ENDIF.
      IF <ITEM_DETAIL>-POSNR > CS_ITEM_DETAIL-POSNR.
        CS_ITEM_DETAIL-POSNR = <ITEM_DETAIL>-POSNR.
      ENDIF.
    ENDIF.

    ADD 10 TO CS_ITEM_DETAIL-POSNR.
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
*& Form CALL_EVENT
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&  IV_EVENT    --> /DBE/OE_EVENT
*&---------------------------------------------------------------------*
FORM CALL_EVENT  USING    IV_EVENT TYPE /DBE/OE_EVENT.

  CALL FUNCTION '/DBE/OE_MAIN_CONTROL'
    EXPORTING
      IV_EVENT         = IV_EVENT
      IO_ORDER         = GO_ORDER
*     IV_ALLOW_DIALOG_IN_RECURSION = ABAP_FALSE
    EXCEPTIONS
      INTERNAL_ERROR   = 1
      NOTHING_SELECTED = 2
      ACTION_ERROR     = 3
      USER_ABORT       = 4
      OTHERS           = 5.
  IF SY-SUBRC <> 0.
*      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
*        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4 INTO DATA(LV_DUMMY).
*      GO_ORDER->BAL_ADD_SYMESSAGE( ).
  ENDIF.

ENDFORM.

*&---------------------------------------------------------------------*
*& Form CALL_ORDER_ENGINE
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&  IV_EVENT     --> /DBE/OE_EVENT
*&  IV_NO_COMMIT --> ABAP_BOOL
*&---------------------------------------------------------------------*
FORM CALL_ORDER_ENGINE  USING IV_EVENT     TYPE /DBE/OE_EVENT
                              IV_NO_COMMIT TYPE ABAP_BOOL.

  DATA:
    LV_NO_CLONE        LIKE GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE,
    LV_RECURSION_DEPTH LIKE GO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH,
    LV_DIALOG          LIKE GO_ORDER->MS_DIALOG_CONTROL-DIALOG,
    LS_BAPIRET         TYPE BAPIRET2,
    LT_BAPIRET         TYPE BAPIRET2_T,
    LV_ERROR           TYPE ABAP_BOOL.

  " Remember old values
  LV_RECURSION_DEPTH        = GO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH.
  LV_NO_CLONE               = GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE.
  LV_DIALOG                 = GO_ORDER->MS_DIALOG_CONTROL-DIALOG.

  DATA(LV_NO_COMMIT)        = GO_ORDER->MS_OE_CONTROL-NO_COMMIT.
  DATA(LV_DIALOG_NO_COMMIT) = GO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT.

  " Set the action specific settings
  IF IV_EVENT = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW.
    GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE = ABAP_TRUE.
  ENDIF.
  GO_ORDER->MS_DIALOG_CONTROL-DIALOG     = ABAP_FALSE.

  GO_ORDER->MS_OE_CONTROL-NO_COMMIT      = IV_NO_COMMIT.
  GO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT  = IV_NO_COMMIT.

  " Call the order engine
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

  LT_BAPIRET[] = GO_ORDER->BAL_EXPORT( ).
  IF LS_BAPIRET-ID IS NOT INITIAL.
    INSERT LS_BAPIRET INTO LT_BAPIRET[] INDEX 1.
  ENDIF.

  " Set back the previous values
  " set back the recursion depth. Unfortunatelly /DBE/ORD_INT_ORDER_ENGINE_CALL resets it
  GO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH = LV_RECURSION_DEPTH.
  GO_ORDER->MS_DIALOG_CONTROL-NO_CLONE    = LV_NO_CLONE.
  GO_ORDER->MS_DIALOG_CONTROL-DIALOG      = LV_DIALOG.

  GO_ORDER->MS_OE_CONTROL-NO_COMMIT       = LV_NO_COMMIT.
  GO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT   = LV_DIALOG_NO_COMMIT.

  " Do the clean up
  " in some scenarios the positions remail in the Item Detail (e.g. using Rejected Jobs).
  " This blocks the further usage of the order
  CLEAR GO_ORDER->MT_ITEM_DETAIL[].
  CLEAR GO_ORDER->MT_JOB_DETAIL[].
  CLEAR GO_ORDER->MT_TASK_DETAIL[].
  GO_ORDER->BAL_TMP_REFRESH( ).

  " Raise the exception if the error occured
  "  GO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET[] ).
  IF LV_ERROR = ABAP_TRUE.
    RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form PREPARE_JOB_FROM_SM
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> SM
*&      <-- JOB
*&---------------------------------------------------------------------*
FORM PREPARE_JOB_FROM_SM  USING    JOB          TYPE /DBE/JOB_COM
                                   SM           TYPE ZXJST_T_SM_RBI_RES
                                   SMP          TYPE ZXJST_T_SM_RBI_RES_SMP
                                   PARENT_JOBNR TYPE /DBE/JOBNR
                          CHANGING RS_RESULT    TYPE /DBE/JOB_COM.



  IF PARENT_JOBNR IS NOT INITIAL.
    DATA(SM_JOB) = GO_ORDER->MT_JOB_COM[ JOBNR = PARENT_JOBNR ].
  ENDIF.

  IF JOB IS NOT INITIAL.

    RS_RESULT = VALUE #( LET DESCRIPTION = XCO_CP=>STRING( SM-DESCRIPTION )
                             DMGCODE     = XCO_CP=>STRING( SM-CODEWORD )
                             DMGTEXT     = XCO_CP=>STRING( SM-DESCRIPTIONWITHCODEWORD )
                             SMP_DESC    = XCO_CP=>STRING( SMP-DESCRIPTION )
                         IN

                         BASE JOB

*                          CHGND            = 'I'
*                          SLCTD_EXT        = ABAP_TRUE
*                          SLCTD            = ABAP_TRUE

                         VBELN            = GO_ORDER->MS_VBAK_COM-VBELN
                         SYNC_JOB_TASK    = ABAP_TRUE                           " Synchronize Job and Task FLAG

                         JOB_TYPE         = COND #( WHEN SM IS NOT INITIAL
                                                    THEN COND #(
                                                                 WHEN LINE_EXISTS( MT_JOB_TYPE[ XJS_TYPE = 'SM' SM_TYPE = SM-TYPE ] )
                                                                 THEN MT_JOB_TYPE[ SM_TYPE = SM-TYPE ]-JOB_TYPE
                                                               )
                                                    WHEN SMP IS NOT INITIAL
                                                    THEN SM_JOB-JOB_TYPE
                                                  )

                         DESCR1           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 1   )->TO( 40  )->VALUE ELSE DESCRIPTION->FROM( 1   )->TO( 40  )->VALUE )
                         DESCR2           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 41  )->TO( 80  )->VALUE ELSE DESCRIPTION->FROM( 41  )->TO( 80  )->VALUE )
                         DESCR3           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 81  )->TO( 120 )->VALUE ELSE DESCRIPTION->FROM( 81  )->TO( 120 )->VALUE )
                         DESCR4           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 121 )->TO( 160 )->VALUE ELSE DESCRIPTION->FROM( 121 )->TO( 160 )->VALUE )

                         ZZ_CC_ORIGIN     = COND #(
                                                    WHEN SM  IS NOT INITIAL THEN SM-ORIGIN
                                                    WHEN SMP IS NOT INITIAL THEN SMP-ORIGIN
                                                  )
                         ZZ_CC_IDENTIFIER = COND #(
                                                    WHEN SM  IS NOT INITIAL THEN SM-IDENTIFIER
                                                    WHEN SMP IS NOT INITIAL THEN SMP-NUMBER
                                                  )
                         ZZ_CC_ETAG       = COND #(
                                                    WHEN SM  IS NOT INITIAL THEN REPLACE( VAL = SM-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                                  )

                         Z_WTY_TYPE       = COND #( WHEN SM-DAMAGEKEYCODE     IS NOT INITIAL THEN DMGCODE->FROM( 1 )->TO( 2 )->VALUE )
                         Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
*                           Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
                         Z_DMG_TEXT       = DMGTEXT->FROM( 1 )->TO( 100 )->VALUE

                         Z_RPLCD_PART     = 'DUMMY'
                         Z_RPLCD_DT       = SY-DATUM
                         Z_RPLCD_BY       = SY-UNAME
                         Z_RPLCD_MIL      = GO_ORDER->MS_VBAK_COM-MILEAGE
                         Z_RPLCD_UOM      = GO_ORDER->MS_VBAK_COM-MILEAGE_UOM

                         ZZ_SM_TYPE       = COND #(
                                                    WHEN SM IS NOT INITIAL THEN SM-TYPE
                                                  )
                         ZZ_SM_STATE      = SM-STATE
                         ZZ_SM_SELECTED   = ABAP_TRUE

                         ZZ_SP_SELECTED   = COND #(
                                                    WHEN SMP IS NOT INITIAL THEN ABAP_TRUE
                                                    ELSE ABAP_FALSE )
                         ZZ_SP_PARENT_JOB = COND #(
                                                    WHEN SMP IS NOT INITIAL THEN PARENT_JOBNR
                                                  )
         ).

  ELSE.

    RS_RESULT = VALUE #( LET DESCRIPTION = XCO_CP=>STRING( SM-DESCRIPTION )
                             DMGCODE     = XCO_CP=>STRING( SM-CODEWORD )
                             DMGTEXT     = XCO_CP=>STRING( SM-DESCRIPTIONWITHCODEWORD )
                             SMP_DESC    = XCO_CP=>STRING( SMP-DESCRIPTION )
                         IN

                         BASE JOB

*                          CHGND            = 'I'
*                          SLCTD_EXT        = ABAP_TRUE
*                          SLCTD            = ABAP_TRUE

                         VBELN            = GO_ORDER->MS_VBAK_COM-VBELN
                         JOBNR            = COND #( WHEN SM-DMSEXTERNALID IS NOT INITIAL THEN SM-DMSEXTERNALID ELSE GO_ORDER->GET_NEXT_JOBNR( ) )
                         SYNC_JOB_TASK    = ABAP_TRUE                            " Synchronize Job and Task FLAG

                         JOB_TYPE         = COND #( WHEN SM IS NOT INITIAL
                                                    THEN COND #(
                                                                 WHEN LINE_EXISTS( MT_JOB_TYPE[ XJS_TYPE = 'SM' SM_TYPE = SM-TYPE ] )
                                                                 THEN MT_JOB_TYPE[ SM_TYPE = SM-TYPE ]-JOB_TYPE
                                                               )
                                                    WHEN SMP IS NOT INITIAL
                                                    THEN SM_JOB-JOB_TYPE
                                                  )

                         DESCR1           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 1   )->TO( 40  )->VALUE ELSE DESCRIPTION->FROM( 1   )->TO( 40  )->VALUE )
                         DESCR2           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 41  )->TO( 80  )->VALUE ELSE DESCRIPTION->FROM( 41  )->TO( 80  )->VALUE )
                         DESCR3           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 81  )->TO( 120 )->VALUE ELSE DESCRIPTION->FROM( 81  )->TO( 120 )->VALUE )
                         DESCR4           = COND #( WHEN SMP IS NOT INITIAL THEN SMP_DESC->FROM( 121 )->TO( 160 )->VALUE ELSE DESCRIPTION->FROM( 121 )->TO( 160 )->VALUE )

                         ZZ_CC_ORIGIN     = COND #(
                                                    WHEN SM  IS NOT INITIAL THEN SM-ORIGIN
                                                    WHEN SMP IS NOT INITIAL THEN SMP-ORIGIN
                                                  )
                         ZZ_CC_IDENTIFIER = COND #(
                                                    WHEN SM  IS NOT INITIAL THEN SM-IDENTIFIER
                                                    WHEN SMP IS NOT INITIAL THEN SMP-NUMBER
                                                  )
                         ZZ_CC_ETAG       = COND #(
                                                    WHEN SM  IS NOT INITIAL THEN REPLACE( VAL = SM-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                                  )

                         Z_WTY_TYPE       = COND #( WHEN SM-DAMAGEKEYCODE     IS NOT INITIAL THEN DMGCODE->FROM( 1 )->TO( 2 )->VALUE )
                         Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
*                           Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
                         Z_DMG_TEXT       = DMGTEXT->FROM( 1 )->TO( 100 )->VALUE

                         Z_RPLCD_PART     = 'DUMMY'
                         Z_RPLCD_DT       = SY-DATUM
                         Z_RPLCD_BY       = SY-UNAME
                         Z_RPLCD_MIL      = GO_ORDER->MS_VBAK_COM-MILEAGE
                         Z_RPLCD_UOM      = GO_ORDER->MS_VBAK_COM-MILEAGE_UOM

                         ZZ_SM_TYPE       = COND #(
                                                    WHEN SM IS NOT INITIAL THEN SM-TYPE
                                                  )
                         ZZ_SM_STATE      = SM-STATE
                         ZZ_SM_SELECTED   = ABAP_TRUE

                         ZZ_SP_SELECTED   = COND #(
                                                    WHEN SMP IS NOT INITIAL THEN ABAP_TRUE
                                                    ELSE ABAP_FALSE )
                         ZZ_SP_PARENT_JOB = COND #(
                                                    WHEN SMP IS NOT INITIAL THEN PARENT_JOBNR
                                                  )

         ).
  ENDIF.

ENDFORM.
*&---------------------------------------------------------------------*
*& Form PREPARE_ITEM
*&---------------------------------------------------------------------*
*& text
*&---------------------------------------------------------------------*
*&      --> ITEM
*&      --> JOB_JOBNR
*&      --> SM_IDENTIFIER
*&      --> OPERATION
*&      <-- ITEM
*&---------------------------------------------------------------------*
FORM PREPARE_ITEM  USING    IS_ITEM       TYPE /DBE/S_POS
                            JOBNR         TYPE /DBE/JOBNR
                            CC_IDENTIFIER TYPE STRING
                            OPERATION     TYPE ZXJST_T_OPERATION_RBI_RES
                            PART          TYPE ZXJST_T_PARTS_RBI_RES
                   CHANGING RS_RESULT     TYPE /DBE/S_POS.


  DATA:
    LT_LBR_ITEM_DETAIL      TYPE /DBE/S_POS_TT,
    LV_SUBRC                TYPE SY-SUBRC,
    LO_BADI_ORDER_UI        TYPE REF TO /DBE/BADI_ORDER_UI,
    LO_ORD_PRICING          TYPE REF TO /DBE/CL_ORD_PRICING,
    LT_BAPIRET2             TYPE BAPIRET2_T,
    LV_SKIP_STANDARD_SEARCH TYPE C LENGTH 1,
    LT_INSTANCE_PRICING     TYPE /DBE/INSTANCE_PRICING_T,
    LS_ITCAT                TYPE /DBE/C_ITCATV,
    LS_ITEM_DETAIL          TYPE /DBE/S_POS,
    LS_VBAK_COM             TYPE /DBE/VBAK_COM,
    LV_PACKAGE_ID           TYPE /DBE/PACKAGE_ID,
    LS_PACK_H               TYPE /DBE/PACK_H,
    LT_PACK_V               TYPE /DBE/PACK_V_TAB,
    LT_PACK_I               TYPE /DBE/PACK_I_TAB,
    LV_HR_UPD               TYPE C.

  FIELD-SYMBOLS:
    <LS_VBAP_COM>    TYPE /DBE/VBAP_COM,
    <LS_ITEM_DETAIL> TYPE /DBE/S_POS,
    <LS_BAPIRET2>    LIKE LINE OF LT_BAPIRET2[].

************************************************************************
* Initialize
************************************************************************
  LS_VBAK_COM = GO_ORDER->MS_VBAK_COM.
  CLEAR RS_RESULT.

  SELECT SINGLE
    FROM @GO_ORDER->MT_VBAP_COM AS ITEMS
  FIELDS MAX( ITEMS~TASKNR ) AS TASKNR,
         MAX( ITEMS~SORT_NR ) AS SORTNR
   WHERE JOBS = @JOBNR
    INTO ( @DATA(TASKNR), @DATA(SORTNR) ).

  IF IS_ITEM IS NOT INITIAL.

    IF OPERATION IS NOT INITIAL.
      RS_RESULT = VALUE #( LET ITEM_DESC      = XCO_CP=>STRING( OPERATION-DESCRIPTION )
                               OPERATION_UNIT = COND #( WHEN OPERATION-OPERATIONUNIT  = 'H' OR OPERATION-OPERATIONUNIT = 'AW'  THEN 'STD' ELSE OPERATION-OPERATIONUNIT )
                           IN
                           BASE IS_ITEM

*                             CHGND               = 'U'
*                             SLCTD               = 'X'
*                             SLCTD_EXT           = 'X'

                           JOBS                = JOBNR
                           TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                           SORT_NR             = SORTNR + 1

                           ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                           ZZ_ITEM_IDENTIFIER  = OPERATION-IDENTIFIER
                           ZZ_ITEM_ETAG        = REPLACE( VAL = OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                           ZZ_ITEM_ORIGIN      = OPERATION-ORIGIN
                           ZZ_ITEM_DMS_ORIGIN  = OPERATION-DMSORIGIN

*                             ITOBJID             = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ OPERATION-OPERATIONNUMBERSHORT }|
*                                                           ELSE |{ LABOUR-LABVAL }| )
*                             LABVAL              = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ OPERATION-OPERATIONNUMBERSHORT }|
*                                                           ELSE |{ LABOUR-LABVAL }| )
                           MATNR18             = |LABOUR|
                           ARKTX               = OPERATION-DESCRIPTION
                           DESCR1              = ITEM_DESC->FROM( 1   )->TO( 40  )->VALUE
                           DESCR2              = ITEM_DESC->FROM( 41  )->TO( 80  )->VALUE
                           DESCR3              = ITEM_DESC->FROM( 81  )->TO( 120 )->VALUE
                           DESCR4              = ITEM_DESC->FROM( 121 )->TO( 160 )->VALUE

                           NETWR               = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-PRICENETVALUE   ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-PRICENETVALUE )   )
                           BRTWR               = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-PRICEGROSSVALUE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-PRICEGROSSVALUE ) )
                           ZMENG               = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )
                           KWMENG              = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )
                           KBMENG              = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )
                           TARGET_TIME         = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )
                           ZIEME               = OPERATION_UNIT
                           MEINS               = OPERATION_UNIT
                           VRKME               = OPERATION_UNIT
                           KMEIN               = OPERATION_UNIT

*                             GEWEI               = 'KG'      " WEIGHT UNIT
*                             SKTOF               = 'X'       " CASH DISCOUNT
*                             PRSOK               = 'X'       " PRICING
*                             MATKL               = '90'      " VSS LABOUR VALUE
*                             KTGRM               = 'LA'      " LA  Labour
      ).

*        PUSH LINE POSNR TO GLOBAL TABLE TO SIGNAL THIS UPDATE DOES NOT TRIGGER UPDATE FROM SAP -> XENTRY


    ENDIF.

    IF PART IS NOT INITIAL.
      RS_RESULT = VALUE #( LET ITEM_DESC = XCO_CP=>STRING( PART-DESCRIPTION )
                           IN

                           BASE IS_ITEM

*                             CHGND               = 'U'
*                             SLCTD               = 'X'
*                             SLCTD_EXT           = 'X'

                           JOBS                = JOBNR
                           TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                           SORT_NR             = SORTNR + 1

                           ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                           ZZ_ITEM_IDENTIFIER  = PART-IDENTIFIER
                           ZZ_ITEM_ETAG        = REPLACE( VAL = PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                           ZZ_ITEM_ORIGIN      = PART-ORIGIN
                           ZZ_ITEM_DMS_ORIGIN  = PART-DMSORIGIN
                           ZZ_ITEM_IS_CRITICAL = COND #( WHEN PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )

*                             ITOBJID             = |{ CC_PART-PARTNUMBER }|
                           DESCR1              = ITEM_DESC->FROM( 1   )->TO( 40  )->VALUE
                           DESCR2              = ITEM_DESC->FROM( 41  )->TO( 80  )->VALUE
                           DESCR3              = ITEM_DESC->FROM( 81  )->TO( 120 )->VALUE
                           DESCR4              = ITEM_DESC->FROM( 121 )->TO( 160 )->VALUE
                           ARKTX               = PART-DESCRIPTION
                           ZMENG               = COND #( WHEN PART-QUANTITY = 0        THEN 1 ELSE PART-QUANTITY )
                           KWMENG              = COND #( WHEN PART-QUANTITY = 0        THEN 1 ELSE PART-QUANTITY )
                           KBMENG              = COND #( WHEN PART-QUANTITY = 0        THEN 1 ELSE PART-QUANTITY )
                           NETWR               = COND #( WHEN PART-PRICENETVALUE   = 0 THEN 1 ELSE PART-PRICENETVALUE )
                           BRTWR               = COND #( WHEN PART-PRICEGROSSVALUE = 0 THEN 1 ELSE PART-PRICEGROSSVALUE )
*                             ZIEME               = 'EA'
*                             VRKME               = 'EA'
*                             MEINS               = 'EA'
*                             KMEIN               = 'EA'
      ).

*        PUSH LINE POSNR TO GLOBAL TABLE TO SIGNAL THIS UPDATE DOES NOT TRIGGER UPDATE FROM SAP -> XENTRY

    ENDIF.


  ELSE.

    DATA: LV_ITEM_CATEG TYPE /DBE/ITEM_CATEGORY,
          LV_ITOBJID    TYPE /DBE/ITOBJID.

    IF OPERATION IS NOT INITIAL.
      DATA LABOUR TYPE /DBE/LBROP.

      SELECT SINGLE
        FROM /DBE/LBROP
      FIELDS *
       WHERE LBRCAT = 'MB'
         AND LABVAL = @OPERATION-OPERATIONNUMBERSHORT
        INTO @LABOUR.
      IF SY-SUBRC = 0.
        LV_ITEM_CATEG = 'P001'.
        LV_ITOBJID    = OPERATION-OPERATIONNUMBERSHORT.
      ELSE.
        LV_ITEM_CATEG = 'P008'.
        LV_ITOBJID    = OPERATION-OPERATIONNUMBERSHORT.
      ENDIF.

    ELSEIF PART IS NOT INITIAL.

*        SELECT
*          FROM MARA
*        FIELDS MATNR, ZZPART_NUMBER
*           FOR ALL ENTRIES IN @MT_VBAP_COM
*         WHERE MATNR = @MT_VBAP_COM-MATNR18
*           AND ZZPART_NUMBER IS NOT INITIAL
*          INTO TABLE @DATA(LT_MATERIALS).

      CALL FUNCTION '/DBE/P_MAT_AVAILABILITY'
        EXPORTING
          I_MATNR    = CONV MATNR( |{ PART-PARTNUMBER }| )
          I_WERKS    = GO_ORDER->MS_VBAK_COM-WERKS
          I_MEINS    = 'EA'
          I_ATP_LOCK = ABAP_TRUE
*              IMPORTING
*         E_VRFMG    = E_VRFMG
        EXCEPTIONS
          NOT_FOUND  = 1
          OTHERS     = 2.
      CASE SY-SUBRC.
        WHEN 0.
          LV_ITEM_CATEG = 'P002'.
          LV_ITOBJID    = |{ PART-PARTNUMBER }|.
        WHEN 1.
          LV_ITEM_CATEG = 'P009'.
          LV_ITOBJID    = |{ PART-PARTNUMBER }|.
        WHEN 2.
          MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                  WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDCASE.
    ELSE.
*      SMASH ERROR
      MESSAGE 'CREAING NEW ITEM WITHOUT A REF TO PART/OPERATION IS NOT ALLOWED' TYPE 'I' DISPLAY LIKE 'S'.
    ENDIF.

************************************************************************
* Determine item type
************************************************************************
    CALL FUNCTION '/DBE/ORD_DB_READ_ITCAT'
      EXPORTING
        IV_ITCAT                = LV_ITEM_CATEG
      IMPORTING
        ES_ITCAT                = LS_ITCAT
      EXCEPTIONS
        ITEM_CATAGORY_NOT_FOUND = 1
        OTHERS                  = 2.
    IF SY-SUBRC <> 0.
      MO_LOG->ADD_SYMSG( ).
      RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
    ENDIF.

************************************************************************
* Prepare Item data
************************************************************************
    LS_ITEM_DETAIL-POSNR    = GO_ORDER->GET_NEXT_POSNR( ).

    MOVE-CORRESPONDING LS_VBAK_COM TO LS_ITEM_DETAIL.

    LS_ITEM_DETAIL-ITOBJID  = LV_ITOBJID.
*      LS_ITEM_DETAIL-ZMENG    = 1.
*      LS_ITEM_DETAIL-ITCAT    = LV_ITEM_CATEG.
    LS_ITEM_DETAIL-ITCAT    = LS_ITCAT-ITCAT.
    LS_ITEM_DETAIL-PSTYV    = LS_ITCAT-PSTYV.
    LS_ITEM_DETAIL-PSTYLE   = LS_ITCAT-PSTYLE.
*      LS_ITEM_DETAIL-SPART    = GO_ORDER->MS_VBAK_COM-SPART.
*      LS_ITEM_DETAIL-WERKS    = GO_ORDER->MS_VBAK_COM-WERKS.
*      LS_ITEM_DETAIL-AUFART   = GO_ORDER->MS_VBAK_COM-AUFART.
*      LS_ITEM_DETAIL-MATNRV   = LV_ITOBJID.
    CLEAR GO_ORDER->MT_ITEM_DETAIL[].
    APPEND LS_ITEM_DETAIL TO GO_ORDER->MT_ITEM_DETAIL[] ASSIGNING <LS_ITEM_DETAIL>.
    APPEND LS_ITEM_DETAIL TO LT_LBR_ITEM_DETAIL.

************************************************************************
* Prepare Order data for Pricing Simulation
************************************************************************
    "get pricing flowerpot
    LO_ORD_PRICING ?= GO_ORDER->OBJECT_GET(
      IV_CLASSNAME = /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME
      IV_KEY       = /DBE/CL_ORD_PRICING=>CV_OBJECT_KEY ).
    IF LO_ORD_PRICING IS NOT BOUND.
      MESSAGE E030(/DBE/OE) WITH /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME.
      MO_LOG->ADD_SYMSG( ).
      RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
    ENDIF.

    "get all pricing instance
    LT_INSTANCE_PRICING[] = LO_ORD_PRICING->INSTANCE_GET_ALL( ).

    GET BADI LO_BADI_ORDER_UI.

************************************************************************
* Call the position data determination
* Do it in the similar way like the function /DBE/ORD_UI_ITEM_DET_SEARCH does
************************************************************************
    TRY .
        CALL BADI LO_BADI_ORDER_UI->ITEM_SEARCH
          EXPORTING
            IS_VBAK_COM             = GO_ORDER->MS_VBAK_COM
            IT_INSTANCE_PRICING     = LT_INSTANCE_PRICING[]
          CHANGING
            CT_ITEM_DETAIL          = GO_ORDER->MT_ITEM_DETAIL[]
            CS_ITEM_DETAIL          = <LS_ITEM_DETAIL>
            CS_DIALOG_CONTROL       = GO_ORDER->MS_DIALOG_CONTROL
            CV_SKIP_STANDARD_SEARCH = LV_SKIP_STANDARD_SEARCH
            CT_RETURN               = LT_BAPIRET2[].
        READ TABLE LT_BAPIRET2 TRANSPORTING NO FIELDS
          WITH KEY TYPE = 'E'.
        IF SY-SUBRC = 0.
          MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET2[] ).
          RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
        ENDIF.
      CATCH  CX_SY_DYN_CALL_ILLEGAL_METHOD.
        "do nothing
    ENDTRY.

    IF LV_SKIP_STANDARD_SEARCH IS INITIAL.
      CASE <LS_ITEM_DETAIL>-PSTYV.
        WHEN /DBE/_ORDPOS_TYPE-LBR.
          "Search labour operations
          "Its possible to select multiple labour values at one time
          CALL FUNCTION '/DBE/CO_ORD_LBR_VAL_SEARCH'
            EXPORTING
              I_AWTYP             = LS_VBAK_COM-AWTYP
              IT_INSTANCE_PRICING = LT_INSTANCE_PRICING[]
              IV_DIALOG_MODE      = ABAP_FALSE
            IMPORTING
              ET_RETURN           = LT_BAPIRET2[]
            TABLES
              IT_POS_LBR          = LT_LBR_ITEM_DETAIL[] "inside cleared and filled by c_s_pos
            CHANGING
              C_S_POS             = <LS_ITEM_DETAIL>
              CS_VBAK             = LS_VBAK_COM
            EXCEPTIONS
              NOT_FOUND           = 1
              OTHERS              = 2.
          LV_SUBRC = SY-SUBRC.
          "Error Handling
          READ TABLE LT_BAPIRET2 TRANSPORTING NO FIELDS
            WITH KEY TYPE = 'E'.
          IF SY-SUBRC = 0.
            MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET2[] ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
          ENDIF.
          IF LV_SUBRC <> 0.
            MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET2[] ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
          ENDIF.

        WHEN /DBE/_ORDPOS_TYPE-PART
          OR /DBE/_ORDPOS_TYPE-E_LBR
          OR /DBE/_ORDPOS_TYPE-E_LBR_WO
          OR /DBE/_ORDPOS_TYPE-ACCS.


          "Call the DBM function to determine position values (prices)
          CALL FUNCTION '/DBE/CO_ORD_PART_VAL_SEARCH'
            EXPORTING
              I_VKORG             = GO_ORDER->MS_VBAK_COM-VKORG
              I_WERKS             = GO_ORDER->MS_VBAK_COM-WERKS
              I_BUKRS             = GO_ORDER->MS_VBAK_COM-BUKRS_VF
              IT_INSTANCE_PRICING = LT_INSTANCE_PRICING[]
              I_BACKGROUND        = ABAP_TRUE
            TABLES
              T_RETURN            = LT_BAPIRET2[]
            CHANGING
              C_S_POS             = <LS_ITEM_DETAIL>
              CS_VBAK             = LS_VBAK_COM
            EXCEPTIONS
              NOT_FOUND           = 1
              OTHERS              = 2.
          LV_SUBRC = SY-SUBRC.

          "Error Handling
          READ TABLE LT_BAPIRET2 TRANSPORTING NO FIELDS
               WITH KEY TYPE = 'E'.
          IF SY-SUBRC = 0.
            MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET2[] ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
          ENDIF.
          IF LV_SUBRC <> 0.
            MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET2[] ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
          ENDIF.

          IF <LS_ITEM_DETAIL>-MATNR18 IS INITIAL.
            MESSAGE E001(/DBME/WD8) WITH LV_ITOBJID INTO /DBME/WMA_CL_X_UTIL=>SV_DUMMY.
            MO_LOG->ADD_SYMSG( ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
          ENDIF.


        WHEN '0009'. "/dbe/_ordpos_type-part.

          CONSTANTS:
           GC_NONSTOCK_MAT TYPE MTART VALUE 'NLAG'.
*            IF lo_ord_customizing->mo_ord_itcat->is_vehicle_accessories( ls_item_detail-itcat ) = abap_true OR
*               lo_ord_customizing->mo_ord_itcat->is_model_accessories( ls_item_detail-itcat ) = abap_true.
*              CLEAR ls_item_detail-spart.
*              CLEAR ls_item_detail-mfrnr.
*            ENDIF.


*            MOVE-CORRESPONDING LS_VBAK_COM TO <LS_ITEM_DETAIL>.

          <LS_ITEM_DETAIL>-MFRNR   = LS_VBAK_COM-MFRNR.
          <LS_ITEM_DETAIL>-AWTYP   = LS_VBAK_COM-MFRNR.
          <LS_ITEM_DETAIL>-MATNR18 = LV_ITOBJID.
          <LS_ITEM_DETAIL>-MATNR40 = LV_ITOBJID.
          <LS_ITEM_DETAIL>-MTART   = GC_NONSTOCK_MAT. "non-stock material

          "Call the DBM function to determine position values (prices)
          CALL FUNCTION '/DBE/CO_ORD_PART_VAL_SEARCH'
            EXPORTING
              IT_INSTANCE_PRICING = LT_INSTANCE_PRICING[]
              I_WERKS             = LS_VBAK_COM-WERKS
              I_VKORG             = LS_VBAK_COM-VKORG
              I_BACKGROUND        = ABAP_TRUE
            TABLES
              T_RETURN            = LT_BAPIRET2[]
            CHANGING
              C_S_POS             = <LS_ITEM_DETAIL>
              CS_VBAK             = LS_VBAK_COM
            EXCEPTIONS
              NOT_FOUND           = 1
              OTHERS              = 2.
          LV_SUBRC = SY-SUBRC.

          "Error Handling
          READ TABLE LT_BAPIRET2 TRANSPORTING NO FIELDS
               WITH KEY TYPE = 'E'.
          IF SY-SUBRC = 0.
            MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET2[] ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.

            IF LV_SUBRC = 1.
              MESSAGE E046(/DBE/ODL) WITH LV_ITOBJID INTO /DBME/WMA_CL_X_UTIL=>SV_DUMMY.
              MO_LOG->ADD_SYMSG( ).
              RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
            ENDIF.
            IF LV_SUBRC <> 0.
              MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET2[] ).
              RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
            ENDIF.
          ENDIF.

          IF <LS_ITEM_DETAIL>-MATNR18 IS INITIAL.
            MESSAGE E001(/DBME/WD8) WITH LV_ITOBJID INTO /DBME/WMA_CL_X_UTIL=>SV_DUMMY.
            MO_LOG->ADD_SYMSG( ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
          ENDIF.

        WHEN /DBE/_ORDPOS_TYPE-PACKET.
          "Handle DBM Package
          LV_PACKAGE_ID = LV_ITOBJID.
          CALL FUNCTION '/DBE/PACK_DB_PACKAGE_READ'
            EXPORTING
              IV_PACKAGE_ID = LV_PACKAGE_ID
            IMPORTING
              ES_PACK_H     = LS_PACK_H
              ET_PACK_V     = LT_PACK_V
              ET_PACK_I     = LT_PACK_I.
          IF LS_PACK_H-GUID IS INITIAL.
            MESSAGE E046(/DBE/PACKAGE) WITH LV_PACKAGE_ID INTO /DBME/WMA_CL_X_UTIL=>SV_DUMMY.
            MO_LOG->ADD_SYMSG( ).
            RAISE EXCEPTION TYPE /DBME/CX_CMA_MAIN.
          ENDIF.
          <LS_ITEM_DETAIL>-PACKAGE_ID     = LS_PACK_H-PACKAGE_ID.
          <LS_ITEM_DETAIL>-PACKAGE_ID_EXT = LS_PACK_H-PACKAGE_ID_EXT.
          <LS_ITEM_DETAIL>-PACKAGE_GUID   = LS_PACK_H-GUID.

      ENDCASE.
    ENDIF.

    IF OPERATION IS NOT INITIAL.
      <LS_ITEM_DETAIL> = VALUE #( LET OPERATION_DESC = XCO_CP=>STRING( OPERATION-DESCRIPTION )
                                      OPERATION_UNIT = COND #( WHEN OPERATION-OPERATIONUNIT  = 'H' OR OPERATION-OPERATIONUNIT = 'AW'  THEN 'STD' ELSE OPERATION-OPERATIONUNIT )
                                  IN
                                  BASE <LS_ITEM_DETAIL>
*                                    BASE ITEM

*                                    CHGND               = 'U'
*                                    SLCTD               = 'X'
*                                    SLCTD_EXT           = 'X'

                                  JOBS                = JOBNR
                                  TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                                  SORT_NR             = SORTNR + 1

                                  ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                                  ZZ_ITEM_IDENTIFIER  = OPERATION-IDENTIFIER
                                  ZZ_ITEM_ETAG        = REPLACE( VAL = OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                  ZZ_ITEM_ORIGIN      = OPERATION-ORIGIN
                                  ZZ_ITEM_DMS_ORIGIN  = OPERATION-DMSORIGIN

*                                    ITOBJID             = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ OPERATION-OPERATIONNUMBERSHORT }|
*                                                                  ELSE |{ LABOUR-LABVAL }| )
*                                    LABVAL              = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ OPERATION-OPERATIONNUMBERSHORT }|
*                                                                  ELSE |{ LABOUR-LABVAL }| )
*                                    MATNR18             = |LABOUR|

                                  ARKTX               = OPERATION-DESCRIPTION
                                  DESCR1              = OPERATION_DESC->FROM( 1   )->TO( 40  )->VALUE
                                  DESCR2              = OPERATION_DESC->FROM( 41  )->TO( 80  )->VALUE
                                  DESCR3              = OPERATION_DESC->FROM( 81  )->TO( 120 )->VALUE
                                  DESCR4              = OPERATION_DESC->FROM( 121 )->TO( 160 )->VALUE

                                  NETWR               = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-PRICENETVALUE   ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-PRICENETVALUE )   )
                                  BRTWR               = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-PRICEGROSSVALUE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-PRICEGROSSVALUE ) )
                                  ZMENG               = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )
                                  KWMENG              = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )
                                  KBMENG              = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )
                                  TARGET_TIME         = COND #( WHEN CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( OPERATION-OPERATIONVALUE )  )

                                  ITSTAT              = 'I070'  " CLOSED

                                  ZIEME               = OPERATION_UNIT
                                  MEINS               = OPERATION_UNIT
                                  VRKME               = OPERATION_UNIT
                                  KMEIN               = OPERATION_UNIT

*                                    GEWEI               = 'KG'      " WEIGHT UNIT
*                                    SKTOF               = 'X'       " CASH DISCOUNT
*                                    PRSOK               = 'X'       " PRICING
*                                    MATKL               = '90'      " VSS LABOUR VALUE
*                                    KTGRM               = 'LA'      " LA  Labour
      ).

    ENDIF.

    IF PART IS NOT INITIAL.
      <LS_ITEM_DETAIL> = VALUE #( LET PART_DESC = XCO_CP=>STRING( PART-DESCRIPTION )
                                  IN

                                  BASE <LS_ITEM_DETAIL>
*                                    BASE ITEM

*                                    CHGND               = 'U'
*                                    SLCTD               = 'X'
*                                    SLCTD_EXT           = 'X'

                                  JOBS                = JOBNR
                                  TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                                  SORT_NR             = SORTNR + 1

                                  ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                                  ZZ_ITEM_IDENTIFIER  = PART-IDENTIFIER
                                  ZZ_ITEM_ETAG        = REPLACE( VAL = PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                  ZZ_ITEM_ORIGIN      = PART-ORIGIN
                                  ZZ_ITEM_DMS_ORIGIN  = PART-DMSORIGIN
                                  ZZ_ITEM_IS_CRITICAL = COND #( WHEN PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )

*                                    ITOBJID             = |{ CC_PART-PARTNUMBER }|
                                  MATNR18             = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN '112233:MB' ELSE <LS_ITEM_DETAIL>-ITOBJID )
                                  MATNR40             = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN '112233:MB' ELSE <LS_ITEM_DETAIL>-ITOBJID )

                                  DESCR1              = PART_DESC->FROM( 1   )->TO( 40  )->VALUE
                                  DESCR2              = PART_DESC->FROM( 41  )->TO( 80  )->VALUE
                                  DESCR3              = PART_DESC->FROM( 81  )->TO( 120 )->VALUE
                                  DESCR4              = PART_DESC->FROM( 121 )->TO( 160 )->VALUE
                                  ARKTX               = PART-DESCRIPTION

                                  ZMENG               = COND #( WHEN PART-QUANTITY        = 0 THEN 1 ELSE PART-QUANTITY )
                                  KWMENG              = COND #( WHEN PART-QUANTITY        = 0 THEN 1 ELSE PART-QUANTITY )
                                  KBMENG              = COND #( WHEN PART-QUANTITY        = 0 THEN 1 ELSE PART-QUANTITY )
                                  NETWR               = COND #( WHEN PART-PRICENETVALUE   = 0 THEN 1 ELSE PART-PRICENETVALUE )
                                  BRTWR               = COND #( WHEN PART-PRICEGROSSVALUE = 0 THEN 1 ELSE PART-PRICEGROSSVALUE )

                                  ITSTAT              = 'I070'  " CLOSED

                                  ZIEME               = 'EA'
                                  VRKME               = 'EA'
                                  MEINS               = 'EA'
                                  KMEIN               = 'EA'
                                  PRSOK               = 'X'
                                  GEWEI               = 'KG'    " WEIGHT UNIT
                                  SKTOF               = 'X'     " CASH DISCOUNT
                                  MATKL               = '2000'  " Parts
                                  KTGRM               = 'PT'    " Parts

*                                    ZIEME               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'EA'   )
*                                    VRKME               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'EA'   )
*                                    MEINS               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'EA'   )
*                                    KMEIN               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'EA'   )
*                                    PRSOK               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'X'    )
*                                    GEWEI               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'KG'   )   " WEIGHT UNIT
*                                    SKTOF               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'X'    )   " CASH DISCOUNT
*                                    MATKL               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN '2000' )   " Parts
*                                    KTGRM               = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN 'PT'   )   " Parts

      ).

    ENDIF.

**********************************************************************************
*     Pass the newly created position to the caller
*********(************************************************************************
    RS_RESULT = <LS_ITEM_DETAIL>.

    GO_ORDER->MO_STATUS->SET_ITEM(
      IV_ACTION = 'ITEM_CHANGE'                   " Status ID in Order Control
      IV_STATUS = 'C'                             " Status of the document
      IV_POSNR  = RS_RESULT-POSNR                 " Item Number
      IV_JOBNR  = RS_RESULT-JOBS                  " Job Number
      IV_TASKNR = RS_RESULT-JOBS                  " Task Number
    ).

*      GO_ORDER->MO_STATUS->REMOVE_RELEVANCE_ITEM(
*        EXPORTING
*          IV_POSNR     = RS_RESULT-POSNR                 " Item Number
*          IV_JOBNR     = RS_RESULT-JOBS                  " Job Number
*          IV_TASKNR    = RS_RESULT-JOBS                  " Task Number
*          IV_ACTION    = 'ITEM_CHANGE'                   " Action in Order Control
**        EXCEPTIONS
**          NOT_POSSIBLE = 1                " Status Entry does not exist
**          OTHERS       = 2
*      ).
*      IF SY-SUBRC <> 0.
**       MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
**         WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
*        IF SY-UNAME = 'AHMED.NASR'.
*          BREAK-POINT.
*        ENDIF.
*      ENDIF.

  ENDIF.

  RS_RESULT-ZMENG  = ABS( RS_RESULT-ZMENG ).
  RS_RESULT-KWMENG = ABS( RS_RESULT-KWMENG ).
  RS_RESULT-KBMENG = ABS( RS_RESULT-KBMENG ).

ENDFORM.
