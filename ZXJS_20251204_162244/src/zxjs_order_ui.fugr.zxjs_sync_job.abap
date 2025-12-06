  FUNCTION ZXJS_SYNC_JOB.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER
*"  EXPORTING
*"     VALUE(RESPONSE_SUCCESS) TYPE  ZXJST_T_JOB_GET_RES
*"     VALUE(RESPONSE_ERROR) TYPE  ZXJST_TY_STD_RES_ERROR
*"  EXCEPTIONS
*"      SYSTEM_MAPPING_NOT_FOUND
*"      NO_LINE_SELECTED
*"----------------------------------------------------------------------
*& ------------------------- *
    DATA: JOB_LOOP_INDEX    TYPE SYINDEX,
          ITEM_LOOP_INDEX   TYPE SYINDEX,

          ET_IDENTIFIER     TYPE TABLE_OF_STRINGS,
          IDENTIFIER        TYPE STRING,
          ITEM              TYPE /DBE/S_POS,

          LO_ORD_SLCTD      TYPE REF TO /DBE/CL_ORDER_SLCTD,
          LO_ORD_OBJECT     TYPE REF TO /DBE/CL_ORD_OBJECT,

          JOB_CUSTOMER_NOTE TYPE STRING,
          JOB_CAUSE         TYPE STRING,
          JOB_CORRECTION    TYPE STRING,

          LT_CC             TYPE ZXJST_TT_CC_REQ,

          E_VRFMG           TYPE VRFMG,
          LV_DUMMY          TYPE C,
          LS_LTEXT          TYPE /DBE/LT_LTEXT,
          LO_CL_ORD_TEXT    TYPE REF TO /DBE/CL_ORD_TEXT,
          LABVAL            TYPE /DBE/LBROP-LABVAL,
          LABOUR            TYPE /DBE/LBROP.
*& ------------------------- *

  IF IO_ORDER IS BOUND.
    GO_ORDER   = IO_ORDER.
  ENDIF.

  PERFORM INITIALIZE_XJS.
  LO_XJS_JOB = ZCL_XJS_JOB=>GET_INSTANCE( ).

  REFRESH:
           GO_ORDER->MT_JOB_DETAIL,
           GO_ORDER->MT_ITEM_DETAIL.
*& ------------------------- *
    IF GO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER IS NOT INITIAL.
*      PAIR WITH THIS IDENTIFIER
      IDENTIFIER = GO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER.
    ELSE.
*      LIST DOWN JOBS PAIRED WITH THIS VSS ORDER AND PAIR WITH IT
*     Display Popup to select which Xentry Job to Sync with
      CALL FUNCTION 'ZXJS_DISPLAY_JOB_LIST'
        EXPORTING
*         IV_TITLE1                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
*         IV_TITLE2                = |to sync with order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|
          IV_TITLE3                = |sync VSS Order { GO_ORDER->MS_VBAK_DB-VBELN ALPHA = OUT }|              " 'Link VSS Order '
          IV_TITLE4                = | to|
          IO_ORDER                 = GO_ORDER
          IO_JOB                   = LO_XJS_JOB
        IMPORTING
          ET_IDENTIFIER            = ET_IDENTIFIER
        EXCEPTIONS
          SYSTEM_MAPPING_NOT_FOUND = 1
          NO_LINE_SELECTED         = 2
          OTHERS                   = 3.

      IF LINE_EXISTS( ET_IDENTIFIER[ 1 ] ).
        IDENTIFIER = ET_IDENTIFIER[ 1 ].
      ENDIF.

    ENDIF.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
    IF IDENTIFIER IS INITIAL.
      MESSAGE 'No Identifier was selected, Sync Aborted' TYPE 'S'.
      RETURN.
    ENDIF.
*& ---------------------------------------------------------------------------------------- *
    SELECT
      FROM MARA
    FIELDS MATNR, ZZPART_NUMBER
       FOR ALL ENTRIES IN @MT_VBAP_COM
     WHERE MATNR = @MT_VBAP_COM-MATNR18
       AND ZZPART_NUMBER IS NOT INITIAL
      INTO TABLE @DATA(LT_MATERIALS).
*& ---------------------------------------------------------------------------------------- *
*    READ LINKED XENTRY JOB
    LO_XJS_JOB->GET_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
        SERVER           = S_SYSTEM_MAP-SERVER
        IDENTIFIER       = IDENTIFIER
      IMPORTING
        RESPONSE_SUCCESS = GETBYID_RESPONSE_SUCCESS
        RESPONSE_ERROR   = GETBYID_RESPONSE_ERROR
    ).
    IF GETBYID_RESPONSE_SUCCESS IS NOT INITIAL.

      GO_ORDER->MS_DIALOG_CONTROL-AUTO_SAVE_ANSWER     = '1'.

*     HEADER CHANGES
      IF GO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL                             OR
         GO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER <> GETBYID_RESPONSE_SUCCESS-IDENTIFIER OR
         GO_ORDER->MS_VBAK_COM-ZZ_JOB_ETAG        < REPLACE( VAL = GETBYID_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 ).

*         INITIAL FILL HEADER DETAIL
        GO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE GO_ORDER->MS_VBAK_COM

                                              CHGND             = 'U'
                                              SLCTD             = 'X'

                                              ZZ_JOB_IDENTIFIER = GETBYID_RESPONSE_SUCCESS-IDENTIFIER
                                              ZZ_JOB_ETAG       = REPLACE( VAL = GETBYID_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                              ZZ_JOB_ORIGIN     = GETBYID_RESPONSE_SUCCESS-INITIATOR

*                                            Basic & Maintenance
                                              MILEAGE           = GETBYID_RESPONSE_SUCCESS-BASICANDMAINTENANCEDATA-ODOMETER-VALUE
                                              MILEAGE_UOM       = GETBYID_RESPONSE_SUCCESS-BASICANDMAINTENANCEDATA-ODOMETER-UNIT

*                                            Vehicle Data
                                              LICPL             = GETBYID_RESPONSE_SUCCESS-LICENSEPLATENUMBER
                                              VMODEL            = GETBYID_RESPONSE_SUCCESS-VEHICLE-MODELTYPE
                                              VMODEL_TXT        = GETBYID_RESPONSE_SUCCESS-VEHICLE-SALESDESIGNATION
                                              VHVIN             = GETBYID_RESPONSE_SUCCESS-VEHICLE-VIN

*                                            Customer Data (Currently will not sync from xentry to vss)
        ).
        PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ABAP_FALSE.
      ENDIF.

*     ONLY JOBS HAVE CORRESPONDING TASKS, SO DELETE OTHERWISE
      LOOP AT GO_ORDER->MT_TASK_COM INTO DATA(TASK) WHERE REF_JOB = SPACE.
        GO_ORDER->SET_EXT_SLCTD(
          IV_INDEX   = SY-TABIX
          IV_TABNAME = 'MT_TASK_COM'
        ).
        APPEND VALUE #( BASE TASK
                        CHGND     = 'D'
                        SLCTD     = 'X'
                        SLCTD_EXT = 'X'
        ) TO GO_ORDER->MT_TASK_DETAIL.
      ENDLOOP.
      IF SY-SUBRC = 0.
        PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_TASK_DELETE ABAP_FALSE.
      ENDIF.

*     1.  Loop local → check if missing in remote → DELETE
*      LOOP AT MT_JOB_COM INTO DATA(JOB) WHERE REJECTED = SPACE.
      LOOP AT GO_ORDER->MT_JOB_COM INTO DATA(JOB) WHERE JOBNR <> '000000' AND REJECTED = SPACE.
        IF LINE_EXISTS( GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
*         If same → check ETag → UPDATE if needed
          DATA(CC) = GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].

          IF JOB-ZZ_CC_IDENTIFIER <> CC-IDENTIFIER OR
             JOB-ZZ_CC_ETAG        < REPLACE( VAL = CC-ETAG PCRE = '"' WITH = '' OCC = 0 ).

            JOB_CUSTOMER_NOTE = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z001' ] )
                                         THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                             FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z001' ]-TLINES
                                                             NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                           )
                                       ).

            JOB_CAUSE         = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z002' ] )
                                         THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                             FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z002' ]-TLINES
                                                             NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                           )
                                       ).

            JOB_CORRECTION    = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z003' ] )
                                         THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                             FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z003' ]-TLINES
                                                             NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                           )
                                       ).

            JOB = VALUE #( LET CREATE_CC_TITLE   = XCO_CP=>STRING( CC-TITLE )
                               CREATE_CC_DMGCODE = XCO_CP=>STRING( CC-DAMAGEKEYCODE )
                               CREATE_CC_DMGTEXT = XCO_CP=>STRING( CC-DAMAGEKEYDEFECTTYPEDESCRIPTION )
                           IN
                           BASE JOB

                           CHGND               = 'U'
                           SLCTD               = 'X'
                           SLCTD_EXT           = 'X'

                           ZZ_CC_TYPE          = COND #(
                                                         WHEN CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                         WHEN CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                         WHEN CC-TYPE = 'COMPLAINT'        THEN '3'
                                                         WHEN CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                         ELSE '1'
                                                       )
                           ZZ_CC_ORIGIN        = CC-ORIGIN
                           ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                           ZZ_CC_ETAG          = REPLACE( VAL = CC-ETAG PCRE = '"' WITH = '' OCC = 0 )

                           DESCR1              = CREATE_CC_TITLE->FROM( 1   )->TO( 40  )->VALUE
                           DESCR2              = CREATE_CC_TITLE->FROM( 41  )->TO( 80  )->VALUE
                           DESCR3              = CREATE_CC_TITLE->FROM( 81  )->TO( 120 )->VALUE
                           DESCR4              = CREATE_CC_TITLE->FROM( 121 )->TO( 160 )->VALUE
                           Z_WTY_TYPE          = COND #( WHEN CC-DAMAGEKEYCODE     IS NOT INITIAL THEN CREATE_CC_DMGCODE->FROM( 1 )->TO( 2 )->VALUE )
                           Z_DMG_CODE          = COND #( WHEN CC-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN CC-DAMAGEKEYCODESCA7 )
                           Z_DMG_TEXT          = CREATE_CC_DMGTEXT->FROM( 1 )->TO( 100 )->VALUE
            ).
            APPEND JOB TO GO_ORDER->MT_JOB_DETAIL.
            READ TABLE GO_ORDER->MT_JOB_COM WITH KEY JOBNR = JOB-JOBNR TRANSPORTING NO FIELDS.
            GO_ORDER->SET_EXT_SLCTD(
              IV_INDEX   = SY-TABIX
              IV_TABNAME = 'MT_JOB_COM'
            ).
            PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_CHANGE ABAP_FALSE.
          ENDIF.

*         Traverse items related to the job
          LOOP AT GO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
*          LOOP AT MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
            CASE ITEM-ITCAT.
              WHEN 'P001' OR 'P008'.
*               Item is an operation
                IF LINE_EXISTS( CC-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ] ).
                  DATA(CC_OPERATION) = CC-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ].

*                 If same → check ETag → UPDATE if needed
                  IF ITEM-ZZ_CC_IDENTIFIER IS INITIAL                             OR
                     ITEM-ZZ_ITEM_IDENTIFIER <> CC_OPERATION-IDENTIFIER           OR
                     ITEM-ZZ_ITEM_ETAG        < REPLACE( VAL = CC_OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 ) OR
                     ITEM-ZMENG              <> CC_OPERATION-OPERATIONVALUE.

                    CLEAR: LABVAL, LABOUR.
                    LABVAL = |%{ CC_OPERATION-OPERATIONNUMBERSHORT }%|.
                    SELECT SINGLE
                      FROM /DBE/LBROP
                    FIELDS *
                     WHERE LBRCAT = 'MB'
                       AND LABVAL = @CC_OPERATION-OPERATIONNUMBERSHORT
                      INTO @LABOUR.
                    ITEM = VALUE #( BASE ITEM
                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

*                                    ITOBJID             = CC_OPERATION-OPERATIONNUMBERSHORT
*                                    ITCAT               = COND #( WHEN CC_OPERATION-ZM = 'X'    THEN 'P008'
*                                                                  WHEN LABOUR-LABVAL IS INITIAL THEN 'P008'
*                                                                  ELSE 'P001' )

                                    ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                                    ZZ_ITEM_ETAG        = REPLACE( VAL = CC_OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                    ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN

                                    ARKTX               = CC_OPERATION-DESCRIPTION
                                    NETWR               = COND #( WHEN CC_OPERATION-PRICENETVALUE   = 0 THEN 1 ELSE CC_OPERATION-PRICENETVALUE )
                                    BRTWR               = COND #( WHEN CC_OPERATION-PRICEGROSSVALUE = 0 THEN 1 ELSE CC_OPERATION-PRICEGROSSVALUE )
                                    ZMENG               = COND #( WHEN CC_OPERATION-OPERATIONVALUE = 0  THEN 1 ELSE CC_OPERATION-OPERATIONVALUE )
                                    TARGET_TIME         = COND #( WHEN CC_OPERATION-OPERATIONVALUE = 0  THEN 1 ELSE CC_OPERATION-OPERATIONVALUE )
                                    KWMENG              = COND #( WHEN CC_OPERATION-OPERATIONVALUE = 0  THEN 1 ELSE CC_OPERATION-OPERATIONVALUE )
                                    KBMENG              = COND #( WHEN CC_OPERATION-OPERATIONVALUE = 0  THEN 1 ELSE CC_OPERATION-OPERATIONVALUE )
                                    VRKME               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )
                                    MEINS               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )
                                    ZIEME               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )
                                    KMEIN               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )
                    ).

                    APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
                    READ TABLE GO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
                    GO_ORDER->SET_EXT_SLCTD(
                      IV_INDEX   = SY-TABIX
                      IV_TABNAME = 'MT_VBAP_COM'
                    ).
                    PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ABAP_FALSE.
                  ENDIF.
                ELSE.

                  IF GO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'TIMEBOOK_CONFIRM'                " Status ID in Order Control
                                                       IV_POSNR  = ITEM-POSNR                        " Item Number of the SD Document
                                                     ) <> 'C'.

*                 Operation does not exist on Xentry Job --> Delete Item
                    APPEND VALUE #( BASE ITEM
                                    CHGND      = 'D'
                                    SLCTD      = 'X'
                                    SLCTD_EXT  = 'X'
                    ) TO GO_ORDER->MT_ITEM_DETAIL.
                    READ TABLE GO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
                    GO_ORDER->SET_EXT_SLCTD(
                      IV_INDEX   = SY-TABIX
                      IV_TABNAME = 'MT_VBAP_COM'
                    ).
                    PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_DELETE ABAP_FALSE.
                  ELSE.
*                    IF SY-UNAME = 'AHMED.NASR'.
*                      BREAK-POINT.
*                    ENDIF.

                    LO_XJS_OPERATIONS = ZCL_XJS_OPERATIONS=>GET_INSTANCE( ).

                    LO_XJS_OPERATIONS->CREATE_OPERATIONS(
                      EXPORTING
                        COMPANY_CODE     = S_SYSTEM_MAP-BUKRS   " Company Code
                        SERVER           = S_SYSTEM_MAP-SERVER  " Server
                        REQUEST_BODY     = VALUE #(
                                                    (
                                                      DMS_EXTERNAL_ID         = CONV STRING( ITEM-POSNR )
                                                      ORIGIN                  = 'DMS'
                                                      LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|
                                                      ZM                      = COND #( WHEN ITEM-ITCAT = 'P008' THEN 'true' ELSE 'false' )
                                                      DESCRIPTION             = CONV STRING( ITEM-ARKTX )
                                                      DESCRIPTION_EDITABLE    = 'true'
                                                      DMS_ORIGIN              = 'LOCAL'
                                                      SEQUENCE_NUMBER         = CONV STRING( ITEM-POSNR )
                                                      OPERATION_NUMBER        = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                                      OPERATION_NUMBER_SHORT  = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                                      OPERATION_VALUE         = CONDENSE( CONV STRING( ITEM-ZMENG ) )
                                                      OPERATION_UNIT          = COND #( WHEN ITEM-VRKME = 'STD' THEN 'H' )
                                                      VALUE_EDITABLE          = 'true'
                                                      PRICE_NAME              = ''
                                                      PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )
                                                      PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM-BRTWR ) )
                                                      INVOICE_CODE            = ''
                                                      EDIT_RESTRICTED         = 'NONE'
                                                      EDIT_RESTRICTED_COMMENT = ''
                                                      CREATED_BY_ROLE         = 'SERVICEADVISOR'
                                                      COMMENT                 = ''
                                                      REFUND                  = COND #( WHEN ITEM-/DBE/BACKLOG = 'X' THEN 'true' ELSE 'false' )
                                                      COMPLETED               = ''
                                                    )
                        )
                        IT_PARAMETERS    = VALUE #(
                                                    ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                        )                " table for name value pairs
                      IMPORTING
                        RESPONSE_SUCCESS = DATA(CRTE_OPER_RESPONSE_SUCCESS)
                        RESPONSE_ERROR   = DATA(CRTE_OPER_RESPONSE_ERROR)
                    ).
                    IF CRTE_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
                      ITEM = VALUE #( BASE ITEM

                                      CHGND               = 'U'
                                      SLCTD               = 'X'
                                      SLCTD_EXT           = 'X'

                                      ZZ_CC_IDENTIFIER   = JOB-ZZ_CC_IDENTIFIER
                                      ZZ_ITEM_IDENTIFIER = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-IDENTIFIER
                                      ZZ_ITEM_ETAG       = REPLACE( VAL = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                      ZZ_ITEM_ORIGIN     = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ORIGIN
                                      ZZ_ITEM_DMS_ORIGIN = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-DMSORIGIN

                      ).
                      APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
                      PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ABAP_FALSE.
                    ELSE.
                    ENDIF.


                  ENDIF.

                ENDIF.
              WHEN 'P002' OR 'P009'.
*               Item is a part
                IF LINE_EXISTS( CC-PARTS[ DMSEXTERNALID = ITEM-POSNR ] ).
                  DATA(CC_PART) = CC-PARTS[ DMSEXTERNALID = ITEM-POSNR ].

*                 If same → check ETag → UPDATE if needed
                  IF ITEM-ZZ_CC_IDENTIFIER IS INITIAL              OR
                     ITEM-ZZ_ITEM_IDENTIFIER <> CC_PART-IDENTIFIER OR
                     ITEM-ZZ_ITEM_ETAG        < REPLACE( VAL = CC_PART-ETAG PCRE = '"' WITH = '' OCC = 0 ) OR
                     ITEM-ZMENG              <> CC_PART-QUANTITY.

                    ITEM = VALUE #( BASE ITEM

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                                    ZZ_ITEM_ETAG        = REPLACE( VAL = CC_PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                    ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                                    ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )

*                                    ITOBJID             = |{ CC_PART-PARTNUMBER }|
                                    ARKTX               = CC_PART-DESCRIPTION
                                    ZMENG               = COND #( WHEN CC_PART-QUANTITY = 0  THEN 1 ELSE CC_PART-QUANTITY )
                                    KWMENG              = COND #( WHEN CC_PART-QUANTITY = 0  THEN 1 ELSE CC_PART-QUANTITY )
                                    KBMENG              = COND #( WHEN CC_PART-QUANTITY = 0  THEN 1 ELSE CC_PART-QUANTITY )
                                    NETWR               = COND #( WHEN CC_PART-PRICENETVALUE   = 0 THEN 1 ELSE CC_PART-PRICENETVALUE )
                                    BRTWR               = COND #( WHEN CC_PART-PRICEGROSSVALUE = 0 THEN 1 ELSE CC_PART-PRICEGROSSVALUE )
                    ).
                    APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
                    READ TABLE GO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
                    GO_ORDER->SET_EXT_SLCTD(
                      IV_INDEX   = SY-TABIX
                      IV_TABNAME = 'MT_VBAP_COM'
                    ).
                    PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ABAP_FALSE.
                  ENDIF.
                ELSE.

                  IF GO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'GDSMVT_CREATE'                   " Status ID in Order Control
                                                       IV_POSNR  = ITEM-POSNR                        " Item Number of the SD Document
                                                     ) <> 'C'.

*                 Part does not exist on Xentry Job --> Delete Item
                    APPEND VALUE #( BASE ITEM
                                    CHGND      = 'D'
                                    SLCTD      = 'X'
                                    SLCTD_EXT  = 'X'
                    ) TO GO_ORDER->MT_ITEM_DETAIL.
                    READ TABLE GO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
                    GO_ORDER->SET_EXT_SLCTD(
                      IV_INDEX   = SY-TABIX
                      IV_TABNAME = 'MT_VBAP_COM'
                    ).
                    PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_DELETE ABAP_FALSE.
                  ELSE.

*                    IF SY-UNAME = 'AHMED.NASR'.
*                      BREAK-POINT.
*                    ENDIF.

*                   Recreate the deleted part from xentry back again
                    LO_XJS_PARTS = ZCL_XJS_PARTS=>GET_INSTANCE( ).

                    LO_XJS_PARTS->CREATE_PARTS(
                      EXPORTING
                        COMPANY_CODE     = S_SYSTEM_MAP-BUKRS   " Company Code
                        SERVER           = S_SYSTEM_MAP-SERVER  " Server
                        REQUEST_BODY     = VALUE #(
                                                   (
                                                     DMS_EXTERNAL_ID         = CONV STRING( ITEM-POSNR )                                                           "
                                                     ORIGIN                  = 'DMS'                                                                               "
                                                     DMS_ORIGIN              = 'LOCAL'                                                                             "
                                                     LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|   "
                                                     SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )                                                              "
                                                     DESCRIPTION             = ITEM-ARKTX                                                                          "
                                                     PART_NUMBER             = COND #( WHEN LINE_EXISTS( LT_MATERIALS[ MATNR = ITEM-MATNR18 ] )
                                                                                       THEN LT_MATERIALS[ MATNR = ITEM-MATNR18 ]-ZZPART_NUMBER                     "
                                                                                       ELSE CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| ) )                           "
*                                                         PART_NUMBER             = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )                                         "
                                                     PART                    = VALUE #( )                                                                          "
                                                     QUANTITY                = CONDENSE( CONV STRING( ITEM-ZMENG ) )                                               "
                                                     NAME                    = |{ ITEM-DESCR1 } { ITEM-DESCR2 } { ITEM-DESCR3 } { ITEM-DESCR4 }|                   "
*                                                         NAME                    = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )                                         "
                                                     PRICE_NAME              = ''                                                                                  "
                                                     PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )                                               "
                                                     PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM-BRTWR ) )                                               "
                                                     INVOICE_CODE            = ''                                                                                  "
                                                     CRITICAL                = 'true'                                                                              "
                                                     AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY'                                                             "
                                                     AVAILABILITY_DATE       = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|   "
                                                     REFUND                  = COND #( WHEN ITEM-/DBE/BACKLOG = ABAP_TRUE THEN 'true' ELSE 'false' )               "
                                                     CREATED_BY_ROLE         = 'SERVICEADVISOR'                                                                    "
                                                     FAULT_LOCATIONS         = VALUE #( )                                                                          "
                                                     DAMAGE_CAUSING_PART     = COND #( WHEN ITEM-CAUSP = 'X' THEN 'true' ELSE 'false' )                            "
                                                     COMPLETED               = ''                                                                                  "
                                                     EDIT_RESTRICTED         = 'NONE'                                                                              "
                                                     EDIT_RESTRICTED_COMMENT = ''                                                                                  "
                                                   )
                        )
                        IT_PARAMETERS    = VALUE #(
                                                    ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                        )                " table for name value pairs
                      IMPORTING
                        RESPONSE_SUCCESS = DATA(CRTE_PART_RESPONSE_SUCCESS)
                        RESPONSE_ERROR   = DATA(CRTE_PART_RESPONSE_ERROR)
                    ).
                    IF CRTE_PART_RESPONSE_SUCCESS IS NOT INITIAL.
                      ITEM = VALUE #( BASE ITEM

                                      CHGND               = 'U'
                                      SLCTD               = 'X'
                                      SLCTD_EXT           = 'X'

                                      ZZ_CC_IDENTIFIER    = JOB-ZZ_CC_IDENTIFIER
                                      ZZ_ITEM_IDENTIFIER  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-IDENTIFIER
                                      ZZ_ITEM_ETAG        = REPLACE( VAL = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                      ZZ_ITEM_ORIGIN      = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ORIGIN
                                      ZZ_ITEM_DMS_ORIGIN  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-DMSORIGIN
                                      ZZ_ITEM_IS_CRITICAL = COND #( WHEN CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )
                      ).

                      APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
                      PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ABAP_FALSE.
                    ELSE.
                    ENDIF.

                  ENDIF.

                ENDIF.
              WHEN OTHERS.
            ENDCASE.
          ENDLOOP.
        ELSE.

          DATA(ABORT_JOB_DELETE) = ABAP_FALSE.

*         First delete any linked items
*          LOOP AT MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR.
          LOOP AT GO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
            CASE ITEM-ITCAT.
              WHEN 'P001' OR 'P008'.
                IF GO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'TIMEBOOK_CONFIRM'      " Status ID in Order Control
                                                     IV_POSNR  = ITEM-POSNR              " Item Number of the SD Document
                                    ) <> 'C'.
                  ABORT_JOB_DELETE = ABAP_TRUE.
                ENDIF.
              WHEN 'P002' OR 'P009'.
                IF GO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'GDSMVT_CREATE'         " Status ID in Order Control
                                                     IV_POSNR  = ITEM-POSNR              " Item Number of the SD Document
                                    ) <> 'C'.
                  ABORT_JOB_DELETE = ABAP_TRUE.
                ENDIF.
              WHEN OTHERS.
            ENDCASE.

          ENDLOOP.

          IF ABORT_JOB_DELETE = ABAP_FALSE.

          ELSE.


            LO_XJS_CUSTOMER_CONCERNS = ZCL_XJS_CUSTOMER_CONCERNS=>GET_INSTANCE( ).

            CLEAR LT_CC.

*           CREATE JOB WITH PARTS AND OPERATIONS IF FOUND
            APPEND VALUE #( LET DMG_TXT = XCO_CP=>STRING( JOB-Z_DMG_TEXT  ) IN
                            DMS_EXTERNAL_ID                = CONDENSE( JOB-JOBNR )            "
                            TITLE                          = |{ JOB-DESCR1 } { JOB-DESCR2 } { JOB-DESCR3 } { JOB-DESCR4 }|           "
                            TYPE                           = COND #(
                                                                     WHEN JOB-ZZ_CC_TYPE = '1' THEN 'UNASSIGNED'
                                                                     WHEN JOB-ZZ_CC_TYPE = '2' THEN 'MAINTENANCE'
                                                                     WHEN JOB-ZZ_CC_TYPE = '3' THEN 'COMPLAINT'
                                                                     WHEN JOB-ZZ_CC_TYPE = '4' THEN 'CUSTOMER_REQUEST'
                                                                     ELSE 'UNASSIGNED'
                                                                   ) " VALID VALUES: UNASSIGNED, COMPLAINT, MAINTENANCE, CUSTOMER_REQUEST
                            ORIGIN                         = 'DMS'                            "
                            LAST_STATUS_ORIGIN             = 'DMS'                            "
                            LAST_STATUS_COMMENT            = ''                               "
                            CONFIRMATION_STATUS            = 'OPEN'                           "
                            CONFIRMATION_METHOD            = ''                               " SIGNATURE

*                             Z001  XPP - Customer Statement
                            CUSTOMER_STATEMENT_NOTE        = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z001' ] )
                                                                     THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                         FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z001' ]-TLINES
                                                                                         NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                       )
                            )                               "
*                             Z002  XPP - Cause
                            CAUSE                          = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z002' ] )
                                                                     THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                         FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z002' ]-TLINES
                                                                                         NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                       )
                            )                             "
*                             Z003  XPP - Correction
                            CORRECTION                     = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z003' ] )
                                                                     THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                         FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z003' ]-TLINES
                                                                                         NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                       )
                            )                                "

                            REMEDY                         = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z003' ] )
                                                                     THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                         FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = JOB-JOBNR TDID = 'Z003' ]-TLINES
                                                                                         NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                       )
                            )                                "
                            COMMENT                        = |Created by user: { TO_LOWER( SY-UNAME ) }|                          "

                            DAMAGE_KEY_CODE                = |{ JOB-Z_WTY_TYPE }{ JOB-Z_DMG_CODE }|                               "
                            DAMAGE_KEY_DEFECT_TYPE_DESCRIP = DMG_TXT->FROM( 1 )->TO( 100 )->VALUE                                                              "

*                           Valid values: PARTS_NOT_AVAILABLE,PENDING_TIPS_CASE,MISSING_SOFTWARE_UPDATE,MISSING_WORKSHOP_CAPACITY,PENDING_FINANCIAL_CONFIRMATION_FROM_INSURANCE,PENDING_FINANCIAL_CONFIRMATION_FROM_CUSTOMER
                            VEHICLE_REPAIR_IS_BLOCKED_BY   = ''                              "

                            WORK_ITEM_STATUS               = 'OPEN'                          "
                            REPAIR_PAUSED                  = ''                              "
                            CERTIFIED_TECHNICIAN_GROUP     = ''                              "
                            CERTIFIED_TECHNICIAN           = VALUE ZXJST_T_SM_RBI_REQ_CT(
                                                                      IDENTIFICATION = ''    " 'D8LABIBA'
                                                                      FIRST_NAME     = ''    " 'Adel'
                                                                      LAST_NAME      = ''    " 'Labib'
                                                                    )
                            EXTERNAL_REFERENCES            = VALUE ZXJST_TT_CC_REQ_EXTREF(
*                                                                                            ( ORIGIN = '' REFERENCE = '' )
                                                                                         )
                            ESKULAB_DECISION               = VALUE ZXJST_T_CC_REQ_ESKLBD(
                                                                                          AUTHORIZATION_NUMBER   = ''
                                                                                          VALID_TO_MILEAGE_UNIT  = ''
                                                                                          VALID_TO_MILEAGE       = ''
                                                                                          DAMAGE_POSITION_STATUS = ''
                                                                                          VALID_TO_DATE          = ''
                                                                                        )
                            OPERATIONS                     = VALUE #( FOR ITEM_O IN GO_ORDER->MT_VBAP_COM
                                                                      WHERE ( JOBS = JOB-JOBNR AND ITCANC = SPACE AND ( ITCAT = 'P001' OR ITCAT = 'P008' ) )
                                                                      (
                                                                        ZM                      = COND #( WHEN ITEM_O-ITCAT = 'P008' THEN 'true' ELSE 'false' )  "
                                                                        ORIGIN                  = 'DMS'                                                          "
                                                                        DMS_ORIGIN              = 'LOCAL'                                                        "
                                                                        LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|
                                                                        DMS_EXTERNAL_ID         = CONDENSE( ITEM_O-POSNR  )                                      "
                                                                        SEQUENCE_NUMBER         = CONDENSE( ITEM_O-POSNR )                                       "
                                                                        OPERATION_NUMBER        = CONDENSE( |{ ITEM_O-ITOBJID ALPHA = OUT }| )                   "
                                                                        OPERATION_NUMBER_SHORT  = CONDENSE( |{ ITEM_O-ITOBJID ALPHA = OUT }| )                   "
                                                                        DESCRIPTION             = ITEM_O-ARKTX                                                   "
                                                                        DESCRIPTION_EDITABLE    = 'true'                                                         "
                                                                        COMMENT                 = ''                                                             "
                                                                        OPERATION_UNIT          = COND #( WHEN ITEM_O-VRKME <> 'H' THEN 'H' )                    "
                                                                        OPERATION_VALUE         = CONDENSE( CONV STRING( ITEM_O-ZMENG ) )                        "
                                                                        VALUE_EDITABLE          = 'true'                                                         "
                                                                        PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM_O-BRTWR ) )                        "
                                                                        PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM_O-NETWR ) )                        "
                                                                        PRICE_NAME              = ''                                                             "
                                                                        CREATED_BY_ROLE         = 'SERVICEADVISOR' " Valid values: SERVICEADVISOR, TECHNICIAN    "
                                                                        COMPLETED               = ''                                                             "
                                                                        REFUND                  = ''                                                             "
                                                                        INVOICE_CODE            = ''                                                             "
                                                                        EDIT_RESTRICTED         = 'NONE'                                                         "
                                                                        EDIT_RESTRICTED_COMMENT = ''                                                             "
                                                                      )
                                                                    )
                            PARTS                          = VALUE #( FOR ITEM_P IN GO_ORDER->MT_VBAP_COM
                                                                      WHERE ( JOBS = JOB-JOBNR AND ITCANC = SPACE AND ( ITCAT = 'P002' OR ITCAT = 'P009' ) )
                                                                      (
                                                                        ORIGIN                  = 'DMS'                                                          "
                                                                        DMS_ORIGIN              = 'LOCAL'                                                        "
                                                                        LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|
                                                                        DMS_EXTERNAL_ID         = CONDENSE( ITEM_P-POSNR )                                       "
                                                                        SEQUENCE_NUMBER         = CONDENSE( ITEM_P-POSNR )                                       "
                                                                        PART_NUMBER             = COND #( WHEN LINE_EXISTS( LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ] )
                                                                                                          THEN LT_MATERIALS[ MATNR = ITEM_P-MATNR18 ]-ZZPART_NUMBER                   "
                                                                                                          ELSE ITEM_P-MATNR18 )
*                                                                          PART_NUMBER             = CONDENSE( |{ ITEM_P-ITOBJID ALPHA = OUT }| )                   "
                                                                        DESCRIPTION             = CONDENSE( CONV STRING( ITEM_P-ARKTX ) )                        "
                                                                        NAME                    = CONDENSE( CONV STRING( ITEM_P-ARKTX ) )                        "
                                                                        QUANTITY                = CONDENSE( CONV STRING( ITEM_P-ZMENG ) )                        "
                                                                        PRICE_NAME              = ''                                                             "
                                                                        PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM_P-NETWR ) )                        "
                                                                        PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM_P-BRTWR ) )                        "
                                                                        FAULT_LOCATIONS         = VALUE #(  )                                                    "
                                                                        AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY' " Valid values: AVAILABLE_IMMEDIATELY, AVAILABLE_IN_1_TO_2_DAYS, NOT_AVAILABLE, NOT_AVAILABLE_DUE_TO_ERROR
                                                                        AVAILABILITY_DATE       = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|
                                                                        CREATED_BY_ROLE         = 'SERVICEADVISOR'                                               " VALID VALUES: SERVICEADVISOR, TECHNICIAN
                                                                        CRITICAL                = 'true'                                                         "
                                                                        REFUND                  = COND #( WHEN ITEM_P-/DBE/BACKLOG = 'X' THEN 'true' )           "
                                                                        COMPLETED               = ''                                                             "
                                                                        INVOICE_CODE            = ''                                                             "
                                                                        DAMAGE_CAUSING_PART     = COND #( WHEN ITEM_P-CAUSP = 'X' THEN 'true' ELSE 'false' )     "
                                                                        EDIT_RESTRICTED         = 'NONE'                                                         "
                                                                        EDIT_RESTRICTED_COMMENT = ''                                                             "
                                                                      )
                                                                     )
            ) TO LT_CC.

            LO_XJS_CUSTOMER_CONCERNS->CREATE_CC(
              EXPORTING
                COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
                SERVER           = S_SYSTEM_MAP-SERVER
                REQUEST_BODY     = LT_CC
                IT_PARAMETERS    = VALUE #(
                                            (  NAME = 'jobIdentifier' VALUE = GO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )                 " table for name value pairs
                                          )
              IMPORTING
                RESPONSE_SUCCESS = DATA(CREATE_CC_RESPONSE_SUCCESS)
                RESPONSE_ERROR   = DATA(CREATE_CC_RESPONSE_ERROR)
            ).
            IF CREATE_CC_RESPONSE_SUCCESS IS NOT INITIAL.
              LOOP AT GO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000' AND REJECTED = SPACE.
                IF LINE_EXISTS( CREATE_CC_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
                  DATA(READ_CC) = CREATE_CC_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].
                  APPEND VALUE #( BASE JOB
                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'
                                  ZZ_CC_IDENTIFIER    = READ_CC-IDENTIFIER
                                  ZZ_CC_ETAG          = REPLACE( VAL = READ_CC-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                  ZZ_CC_ORIGIN        = READ_CC-ORIGIN
                                  ZZ_CC_TYPE          = COND #(
                                                                WHEN READ_CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                                WHEN READ_CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                                WHEN READ_CC-TYPE = 'COMPLAINT'        THEN '3'
                                                                WHEN READ_CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                              )
                                  ZZ_SM_SELECTED      = ''
                                  ZZ_TERMINATION_DATE = ''
                                  ZZ_RETENTION_TIME   = ''
                  ) TO GO_ORDER->MT_JOB_DETAIL.
                  PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_CHANGE ABAP_FALSE.

                  LOOP AT GO_ORDER->MT_VBAP_COM INTO DATA(JOB_ITEM) WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
                    LOOP AT READ_CC-OPERATIONS INTO CC_OPERATION.
                      IF LINE_EXISTS( READ_CC-OPERATIONS[ DMSEXTERNALID = JOB-JOBNR OPERATIONNUMBERSHORT = JOB_ITEM-ITOBJID ] ).
                        APPEND VALUE #( BASE JOB_ITEM
                                        CHGND               = 'U'
                                        SLCTD               = 'X'
                                        SLCTD_EXT           = 'X'
                                        ZZ_CC_IDENTIFIER    = READ_CC-IDENTIFIER
                                        ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                                        ZZ_ITEM_ETAG        = REPLACE( VAL = CC_OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                        ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                                        ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN
                        ) TO GO_ORDER->MT_ITEM_DETAIL.
                        PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ABAP_FALSE.
                      ENDIF.
                    ENDLOOP.

                    LOOP AT READ_CC-PARTS INTO CC_PART.
                      IF LINE_EXISTS( READ_CC-PARTS[ DMSEXTERNALID = JOB-JOBNR PARTNUMBER = JOB_ITEM-ITOBJID ] ).
                        APPEND VALUE #( BASE JOB_ITEM
                                        CHGND               = 'U'
                                        SLCTD               = 'X'
                                        SLCTD_EXT           = 'X'
                                        ZZ_CC_IDENTIFIER    = READ_CC-IDENTIFIER
                                        ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                                        ZZ_ITEM_ETAG        = REPLACE( VAL = CC_PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                                        ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                                        ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                        ) TO GO_ORDER->MT_ITEM_DETAIL.
                        PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ABAP_FALSE.
                      ENDIF.
                    ENDLOOP.
                  ENDLOOP.
                ENDIF.
              ENDLOOP.
*           ACTUALLY THERE IS NO NEED, BECAUSE ALL INSERTED PARTS/OPERATIONS WILL NOT BE INSERTED FROM UPDATE_ORDER_ITEMS METHOD, THEREFORE ONLY HANDLE UPDATE/DELETE FROM THERE
**          REGISTER THE ITEMS ADDED ON THE JOB SO THAT WE SKIP THEM WHEN WE UPDATE THE ORDER ITEMS TO AVOID DUPLICATION
            ELSE.
              GO_ORDER->ROLLBACK_INT( ).
            ENDIF.
          ENDIF.

          LOOP AT GO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
            APPEND VALUE #( BASE ITEM
                            CHGND     = 'D'
                            SLCTD     = 'X'
                            SLCTD_EXT = 'X'
            ) TO GO_ORDER->MT_ITEM_DETAIL.
            READ TABLE GO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
            GO_ORDER->SET_EXT_SLCTD(
              IV_INDEX   = SY-TABIX
              IV_TABNAME = 'MT_VBAP_COM'
            ).
          ENDLOOP.
          PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_DELETE ABAP_FALSE.
*         Does not exist → Remote Deletion Detected → Remove it from VSS Order
          APPEND VALUE #( BASE JOB
                          CHGND     = 'D'
                          SLCTD     = 'X'
                          SLCTD_EXT = 'X'
          ) TO GO_ORDER->MT_JOB_DETAIL.
          READ TABLE GO_ORDER->MT_JOB_COM WITH KEY JOBNR = JOB-JOBNR TRANSPORTING NO FIELDS.
          GO_ORDER->SET_EXT_SLCTD(
            IV_INDEX   = SY-TABIX
            IV_TABNAME = 'MT_JOB_COM'
          ).
          PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_DELETE ABAP_FALSE.
        ENDIF.
      ENDLOOP.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
*     2.  Loop remote → check if exists in local
*	    •	If missing → INSERT
      LOOP AT GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS INTO CC.
        IF LINE_EXISTS( GO_ORDER->MT_JOB_COM[ JOBNR = CC-DMSEXTERNALID ] ).

          JOB = GO_ORDER->MT_JOB_COM[ JOBNR = CC-DMSEXTERNALID ].

*         If same → check operations and parts → UPDATE if needed
          LOOP AT CC-OPERATIONS INTO CC_OPERATION.
            IF NOT LINE_EXISTS( GO_ORDER->MT_VBAP_COM[ JOBS = JOB-JOBNR POSNR = CC_OPERATION-DMSEXTERNALID ITCANC = SPACE ] ).
*            IF NOT LINE_EXISTS( MT_VBAP_COM[ JOBS = JOB-JOBNR POSNR = CC_OPERATION-DMSEXTERNALID ITCANC = SPACE ] ).

              CLEAR: ITEM, LABOUR, LABVAL.
              LABVAL = |%{ CC_OPERATION-OPERATIONNUMBERSHORT }%|.
              SELECT SINGLE
                FROM /DBE/LBROP
              FIELDS *
               WHERE LBRCAT = 'MB'
                 AND LABVAL = @CC_OPERATION-OPERATIONNUMBERSHORT
*                 AND LABVAL LIKE @LABVAL
                INTO @LABOUR.
              IF SY-SUBRC = 0.
                ITEM = VALUE #( ITCAT   = 'P001'
                                ITOBJID = |{ LABOUR-LABVAL }|
                                MATNR18 = LABOUR-MATNR ).
              ELSE.
                ITEM = VALUE #( ITCAT   = 'P008'
                                ITOBJID = |{ CC_OPERATION-OPERATIONNUMBERSHORT }|
                                MATNR18 = |LABOUR| ).
              ENDIF.

              PERFORM PREPARE_ITEM_DETAIL CHANGING ITEM.

              SELECT SINGLE
                FROM @GO_ORDER->MT_VBAP_COM AS ITEMS
              FIELDS MAX( ITEMS~TASKNR ) AS TASKNR,
                     MAX( ITEMS~SORT_NR ) AS SORTNR
               WHERE JOBS = @JOB-JOBNR
                INTO ( @DATA(TASKNR), @DATA(SORTNR) ).

              ITEM = VALUE #( LET ITEM_DESC = XCO_CP=>STRING( CC_OPERATION-DESCRIPTION )
                              IN
                              BASE ITEM
                              CHGND               = 'I'
                              SLCTD_EXT           = 'X'

                              POSNR               = COND #( WHEN CC_OPERATION-DMSEXTERNALID IS NOT INITIAL THEN CC_OPERATION-DMSEXTERNALID )
                              JOBS                = JOB-JOBNR
                              TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOB-JOBNR ELSE TASKNR )

                              ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                              ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                              ZZ_ITEM_ETAG        = REPLACE( VAL = CC_OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                              ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                              ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN

                              ITOBJID             = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ CC_OPERATION-OPERATIONNUMBERSHORT }|
                                                            ELSE |{ LABOUR-LABVAL }| )
                              LABVAL              = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ CC_OPERATION-OPERATIONNUMBERSHORT }|
                                                            ELSE |{ LABOUR-LABVAL }| )
                              MATNR18             = |LABOUR|
                              SORT_NR             = SORTNR + 1
                              ARKTX               = CC_OPERATION-DESCRIPTION
                              DESCR1              = ITEM_DESC->FROM( 1   )->TO( 40  )->VALUE
                              DESCR2              = ITEM_DESC->FROM( 41  )->TO( 80  )->VALUE
                              DESCR3              = ITEM_DESC->FROM( 81  )->TO( 120 )->VALUE
                              DESCR4              = ITEM_DESC->FROM( 121 )->TO( 160 )->VALUE

                              NETWR               = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-PRICENETVALUE   ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-PRICENETVALUE )   )
                              BRTWR               = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-PRICEGROSSVALUE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-PRICEGROSSVALUE ) )
                              ZMENG               = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE  ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE )  )
                              ZIEME               = COND #( WHEN CC_OPERATION-OPERATIONUNIT   = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )

                              TARGET_TIME         = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0    THEN 1     ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                              MEINS               = COND #( WHEN CC_OPERATION-OPERATIONUNIT  = 'H'  THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )

                              KWMENG              = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0    THEN 1     ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                              KBMENG              = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0    THEN 1     ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                              VRKME               = COND #( WHEN CC_OPERATION-OPERATIONUNIT  = 'H'  THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )
                              KMEIN               = COND #( WHEN CC_OPERATION-OPERATIONUNIT  = 'H'  THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )

                              GEWEI               = 'KG'      " WEIGHT UNIT
                              SKTOF               = 'X'       " CASH DISCOUNT
                              PRSOK               = 'X'       " PRICING
                              MATKL               = '90'      " VSS LABOUR VALUE
                              KTGRM               = 'LA'      " LA  Labour
              ).

*           Now we need to send cc-operation the necessary sap details
              LO_XJS_OPERATIONS->UPDATE_OPERATION(
                EXPORTING
                  COMPANY_CODE     = S_SYSTEM_MAP-BUKRS   " Company Code
                  SERVER           = S_SYSTEM_MAP-SERVER  " Server
                  IDENTIFIER       = CC_OPERATION-IDENTIFIER
                  REQUEST_BODY     = VALUE #(
                                              DMS_EXTERNAL_ID         = CONDENSE( ITEM-POSNR )
                                              SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )
                                              OPERATION_NUMBER        = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                              OPERATION_NUMBER_SHORT  = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                              LAST_DMS_PRICE_UPDATE   = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|
                                              DESCRIPTION             = |{ ITEM-DESCR1 } { ITEM-DESCR2 } { ITEM-DESCR3 } { ITEM-DESCR4 }|
                                              DESCRIPTION_EDITABLE    = 'true'
                                              VALUE_EDITABLE          = 'true'
                                              EDIT_RESTRICTED         = 'NONE'
                                              CREATED_BY_ROLE         = 'SERVICEADVISOR'
                                              OPERATION_VALUE         = '1'
                                              COMMENT                 = COND #( WHEN CC_OPERATION-OPERATIONVALUE = 0 AND CC_OPERATION-DMSORIGIN = 'CENTRAL'
                                                                                THEN 'Inserted ZM Operation''s Quantity Set to 1 as Operation cannot be equal to 0'
                                                                                ELSE '' )
                   )
                IMPORTING
                  RESPONSE_SUCCESS = DATA(OPERATION_RESPONSE_SUCCESS)
                  RESPONSE_ERROR   = DATA(OPERATION_RESPONSE_ERROR)
              ).
              IF OPERATION_RESPONSE_SUCCESS IS NOT INITIAL.
                ITEM = VALUE #( BASE ITEM
                                ZZ_ITEM_ETAG        = REPLACE( VAL = OPERATION_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                              ).
                APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
                PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW ABAP_FALSE.
              ENDIF.
            ENDIF.
          ENDLOOP.

*         If same → check operations and parts → UPDATE if needed
          LOOP AT CC-PARTS INTO CC_PART.
            IF NOT LINE_EXISTS( GO_ORDER->MT_VBAP_COM[ JOBS = JOB-JOBNR POSNR = CC_PART-DMSEXTERNALID ITCANC = SPACE ] ).
*            IF NOT LINE_EXISTS( MT_VBAP_COM[ JOBS = JOB-JOBNR POSNR = CC_PART-DMSEXTERNALID ITCANC = SPACE ] ).
              CLEAR ITEM.

              SELECT SINGLE
                FROM MARA
              FIELDS MATNR
               WHERE ZZPART_NUMBER = @CC_PART-PARTNUMBER
                INTO @DATA(MATERIAL_NUMBER).
              IF SY-SUBRC = 0.
                ITEM = VALUE #( ITCAT   = 'P002'
                                ITOBJID = |{ MATERIAL_NUMBER    ALPHA = IN WIDTH = 18 }|
                                MATNR18 = |{ CC_PART-PARTNUMBER ALPHA = IN WIDTH = 18 }|
                                MATNR40 = |{ MATERIAL_NUMBER    ALPHA = IN WIDTH = 18 }| ).
              ELSE.
                ITEM = VALUE #( ITCAT   = 'P009'
                                ITOBJID = |{ CC_PART-PARTNUMBER }|
                                MATNR18 = |{ CC_PART-PARTNUMBER ALPHA = IN WIDTH = 18 }|
                                MATNR40 = |112233:MB| ).
              ENDIF.

              PERFORM PREPARE_ITEM_DETAIL CHANGING ITEM.

              SELECT SINGLE
                FROM @GO_ORDER->MT_VBAP_COM AS ITEMS
              FIELDS MAX( ITEMS~TASKNR ) AS TASKNR,
                     MAX( ITEMS~SORT_NR ) AS SORTNR
               WHERE JOBS = @JOB-JOBNR
                INTO ( @TASKNR, @SORTNR ).

              ITEM = VALUE #( LET ITEM_DESC = XCO_CP=>STRING( CC_PART-DESCRIPTION )
                              IN
                              BASE ITEM
                              CHGND               = 'I'
                              SLCTD_EXT           = 'X'
                              POSNR               = COND #( WHEN CC_PART-DMSEXTERNALID IS NOT INITIAL THEN CC_PART-DMSEXTERNALID )
                              JOBS                = JOB-JOBNR
                              TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOB-JOBNR ELSE TASKNR )
                              ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                              ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                              ZZ_ITEM_ETAG        = REPLACE( VAL = CC_PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                              ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                              ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                              ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )

                              ITOBJID             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN |{ CC_PART-PARTNUMBER }|                       ELSE |{ MATERIAL_NUMBER }| )
                              MATNR40             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN '112233:MB'                                    ELSE |{ MATERIAL_NUMBER }| )
                              MATNR18             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN |{ CC_PART-PARTNUMBER ALPHA = IN WIDTH = 18 }| ELSE |{ MATERIAL_NUMBER }| )

*                              ITOBJID             = |{ CC_PART-PARTNUMBER }|
*                              MATNR40             = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PARTNUMBER }| )
*                              MATNR18             = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PARTNUMBER }| )
                              SORT_NR             = SORTNR + 1
                              ARKTX               = CC_PART-DESCRIPTION
                              DESCR1              = ITEM_DESC->FROM( 1   )->TO( 40  )->VALUE
                              DESCR2              = ITEM_DESC->FROM( 41  )->TO( 80  )->VALUE
                              DESCR3              = ITEM_DESC->FROM( 81  )->TO( 120 )->VALUE
                              DESCR4              = ITEM_DESC->FROM( 121 )->TO( 160 )->VALUE

                              NETWR               = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICENETVALUE   ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICENETVALUE ) )
                              BRTWR               = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICEGROSSVALUE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICEGROSSVALUE ) )
                              ZMENG               = CONV /DBE/AMOUNT( CC_PART-QUANTITY )
                              ZIEME               = 'EA'
                              VRKME               = 'EA'
                              MEINS               = 'EA'
                              KMEIN               = 'EA'
                              PRSOK               = 'X'
                              GEWEI               = 'KG'      " WEIGHT UNIT
                              SKTOF               = 'X'       " CASH DISCOUNT
                              MATKL               = '2000'    " Parts
                              KTGRM               = 'PT'      " Parts
              ).

*           Now we need to send cc-part the necessary sap details
              LO_XJS_PARTS->UPDATE_PARTS(
                EXPORTING
                  COMPANY_CODE     = S_SYSTEM_MAP-BUKRS   " Company Code
                  SERVER           = S_SYSTEM_MAP-SERVER  " Server
                  IDENTIFIER       = CC_PART-IDENTIFIER
                  REQUEST_BODY     = VALUE #(
                                              DMS_EXTERNAL_ID       = CONDENSE( ITEM-POSNR )
                                              SEQUENCE_NUMBER       = CONDENSE( ITEM-POSNR )
                                              PART_NUMBER           = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                              DESCRIPTION           = |{ ITEM-DESCR1 } { ITEM-DESCR2 } { ITEM-DESCR3 } { ITEM-DESCR4 }|
                                              LAST_DMS_PRICE_UPDATE = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|
                                              CREATED_BY_ROLE       = 'SERVICEADVISOR'
                                              EDIT_RESTRICTED       = 'NONE'
                  )
                IMPORTING
                  RESPONSE_SUCCESS = DATA(PART_RESPONSE_SUCCESS)
                  RESPONSE_ERROR   = DATA(PART_RESPONSE_ERROR)
              ).
              IF PART_RESPONSE_SUCCESS IS NOT INITIAL.
                ITEM = VALUE #( BASE ITEM
                                ZZ_ITEM_ETAG        = REPLACE( VAL = PART_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                              ).
                APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
                PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW ABAP_FALSE.
              ENDIF.
            ENDIF.
          ENDLOOP.

        ELSE.

          JOB = VALUE #( LET CC_TITLE   = XCO_CP=>STRING( CC-TITLE )
                             CC_DMGCODE = XCO_CP=>STRING( CC-DAMAGEKEYCODE )
                             CC_DMGTEXT = XCO_CP=>STRING( CC-DAMAGEKEYDEFECTTYPEDESCRIPTION )
                         IN
                         CHGND            = 'I'
                         SLCTD_EXT        = 'X'
                         SLCTD            = 'X'

                         VBELN            = GO_ORDER->MS_VBAK_COM-VBELN
                         JOBNR            = GO_ORDER->GET_NEXT_JOBNR( )
                         SYNC_JOB_TASK    = 'X'                            " Synchronize Job and Task FLAG
                         DESCR1           = CC_TITLE->FROM( 1   )->TO( 40  )->VALUE
                         DESCR2           = CC_TITLE->FROM( 41  )->TO( 80  )->VALUE
                         DESCR3           = CC_TITLE->FROM( 81  )->TO( 120 )->VALUE
                         DESCR4           = CC_TITLE->FROM( 121 )->TO( 160 )->VALUE

                         ZZ_CC_TYPE       = COND #(
                                                    WHEN CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                    WHEN CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                    WHEN CC-TYPE = 'COMPLAINT'        THEN '3'
                                                    WHEN CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                    ELSE '1'
                                                  )
                         ZZ_CC_ORIGIN     = CC-ORIGIN
                         ZZ_CC_IDENTIFIER = CC-IDENTIFIER
                         ZZ_CC_ETAG       = REPLACE( VAL = CC-ETAG PCRE = '"' WITH = '' OCC = 0 )

                         Z_WTY_TYPE       = COND #( WHEN CC-DAMAGEKEYCODE     IS NOT INITIAL THEN CC_DMGCODE->FROM( 1 )->TO( 2 )->VALUE )
                         Z_DMG_CODE       = COND #( WHEN CC-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN CC-DAMAGEKEYCODESCA7 )
                         Z_DMG_TEXT       = CC_DMGTEXT->FROM( 1 )->TO( 100 )->VALUE
          ).

          LO_XJS_CUSTOMER_CONCERNS->UPDATE_CC(
            EXPORTING
              COMPANY_CODE     = S_SYSTEM_MAP-BUKRS   " Company Code
              SERVER           = S_SYSTEM_MAP-SERVER  " Server
              IDENTIFIER       = CC-IDENTIFIER
              REQUEST_BODY     = VALUE #(
                                          DMS_EXTERNAL_ID = CONDENSE( JOB-JOBNR )
                                        )
            IMPORTING
              RESPONSE_SUCCESS = DATA(CC_RESPONSE_SUCCESS)
              RESPONSE_ERROR   = DATA(CC_RESPONSE_ERROR)
          ).
          IF CC_RESPONSE_SUCCESS IS NOT INITIAL.
            JOB = VALUE #( BASE JOB
                            ZZ_CC_ETAG        = REPLACE( VAL = CC_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                          ).
            APPEND JOB TO GO_ORDER->MT_JOB_DETAIL.
            PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_NEW ABAP_FALSE.
          ENDIF.

*         If Operations Exist, add them too
          LOOP AT CC-OPERATIONS INTO CC_OPERATION.
            CLEAR: ITEM, LABVAL, LABOUR.

            LABVAL = |%{ CC_OPERATION-OPERATIONNUMBERSHORT }%|.
            SELECT SINGLE
              FROM /DBE/LBROP
            FIELDS *
             WHERE LBRCAT = 'MB'
               AND LABVAL = @CC_OPERATION-OPERATIONNUMBERSHORT
*               AND LABVAL LIKE @LABVAL
              INTO @LABOUR.
            IF SY-SUBRC = 0.
              ITEM = VALUE #( ITCAT   = 'P001'
                              ITOBJID = |{ LABOUR-LABVAL }|
                              MATNR18 = LABOUR-MATNR ).
            ELSE.
              ITEM = VALUE #( ITCAT   = 'P008'
                              ITOBJID = |{ CC_OPERATION-OPERATIONNUMBERSHORT }|
                              MATNR18 = |LABOUR| ).
            ENDIF.

            PERFORM PREPARE_ITEM_DETAIL CHANGING ITEM.

            SELECT SINGLE
              FROM @GO_ORDER->MT_VBAP_COM AS ITEMS
            FIELDS MAX( ITEMS~TASKNR ) AS TASKNR,
                   MAX( ITEMS~SORT_NR ) AS SORTNR
             WHERE JOBS = @JOB-JOBNR
              INTO ( @TASKNR, @SORTNR ).

            ITEM = VALUE #( LET ITEM_DESC = XCO_CP=>STRING( CC_OPERATION-DESCRIPTION )
                            IN
                            BASE ITEM
                            CHGND               = 'I'
                            SLCTD_EXT           = 'X'
                            POSNR               = COND #( WHEN CC_OPERATION-DMSEXTERNALID IS NOT INITIAL THEN CC_OPERATION-DMSEXTERNALID )
                            JOBS                = JOB-JOBNR
                            TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOB-JOBNR ELSE TASKNR )
                            ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                            ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                            ZZ_ITEM_ETAG        = REPLACE( VAL = CC_OPERATION-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                            ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN

                            ITOBJID             = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ CC_OPERATION-OPERATIONNUMBERSHORT }|
                                                          ELSE |{ LABOUR-LABVAL }| )
                            LABVAL              = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ CC_OPERATION-OPERATIONNUMBERSHORT }|
                                                          ELSE |{ LABOUR-LABVAL }| )
                            MATNR40             = |LABOUR|

                            ARKTX               = CC_OPERATION-DESCRIPTION
                            DESCR1              = ITEM_DESC->FROM( 1   )->TO( 40  )->VALUE
                            DESCR2              = ITEM_DESC->FROM( 41  )->TO( 80  )->VALUE
                            DESCR3              = ITEM_DESC->FROM( 81  )->TO( 120 )->VALUE
                            DESCR4              = ITEM_DESC->FROM( 121 )->TO( 160 )->VALUE

                            NETWR               = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-PRICENETVALUE   ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-PRICENETVALUE ) )
                            BRTWR               = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-PRICEGROSSVALUE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-PRICEGROSSVALUE ) )
                            ZMENG               = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0  THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                            ZIEME               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )

                            TARGET_TIME         = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0  THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                            MEINS               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )

                            KWMENG              = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0  THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                            KBMENG              = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0  THEN 1 ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                            VRKME               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )
                            KMEIN               = COND #( WHEN CC_OPERATION-OPERATIONUNIT = 'H' THEN 'STD' ELSE CC_OPERATION-OPERATIONUNIT )
                            GEWEI               = 'KG'      " WEIGHT UNIT
                            SKTOF               = 'X'       " CASH DISCOUNT
                            PRSOK               = 'X'       " PRICING
                            MATKL               = '90'      " VSS LABOUR VALUE
                            KTGRM               = 'LA'      " LA  Labour
            ).

*           Now we need to send cc-operation the necessary sap details
            LO_XJS_OPERATIONS->UPDATE_OPERATION(
              EXPORTING
                COMPANY_CODE     = S_SYSTEM_MAP-BUKRS   " Company Code
                SERVER           = S_SYSTEM_MAP-SERVER  " Server
                IDENTIFIER       = CC_OPERATION-IDENTIFIER
                REQUEST_BODY     = VALUE #(
                                            DMS_EXTERNAL_ID         = CONDENSE( ITEM-POSNR )
                                            SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )
                                            OPERATION_NUMBER        = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                            OPERATION_NUMBER_SHORT  = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                            DESCRIPTION             = |{ ITEM-DESCR1 } { ITEM-DESCR2 } { ITEM-DESCR3 } { ITEM-DESCR4 }|
                                            DESCRIPTION_EDITABLE    = 'true'
                                            VALUE_EDITABLE          = 'true'
                                            EDIT_RESTRICTED         = 'NONE'
                                            OPERATION_VALUE         = COND #( WHEN CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) = 0
                                                                              THEN 1
                                                                              ELSE CONV /DBE/AMOUNT( CC_OPERATION-OPERATIONVALUE ) )
                                            CREATED_BY_ROLE         = 'SERVICEADVISOR'
                                            COMMENT                 = COND #( WHEN CC_OPERATION-OPERATIONVALUE = 0 AND CC_OPERATION-DMSEXTERNALID = 'CENTRAL'
                                                                              THEN 'Inserted ZM Operation''s Quantity Set to 1 as Operation cannot be equal to 0'
                                                                              ELSE '' )
                 )
              IMPORTING
                RESPONSE_SUCCESS = OPERATION_RESPONSE_SUCCESS
                RESPONSE_ERROR   = OPERATION_RESPONSE_ERROR
            ).
            IF OPERATION_RESPONSE_SUCCESS IS NOT INITIAL.
              ITEM = VALUE #( BASE ITEM
                              ZZ_ITEM_ETAG        = REPLACE( VAL = OPERATION_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ).
              APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
              PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW ABAP_FALSE.
            ENDIF.
          ENDLOOP.

*         If Part Exist, add them too
          LOOP AT CC-PARTS INTO CC_PART.
            CLEAR: ITEM, MATERIAL_NUMBER.

            SELECT SINGLE
              FROM MARA
            FIELDS MATNR
             WHERE ZZPART_NUMBER = @CC_PART-PARTNUMBER
              INTO @MATERIAL_NUMBER.
            IF SY-SUBRC = 0.
              ITEM = VALUE #( ITCAT   = 'P002'
                              ITOBJID = |{ MATERIAL_NUMBER    ALPHA = IN WIDTH = 18 }|
                              MATNR18 = |{ CC_PART-PARTNUMBER ALPHA = IN WIDTH = 18 }|
                              MATNR40 = |{ MATERIAL_NUMBER    ALPHA = IN WIDTH = 18 }| ).
            ELSE.
              ITEM = VALUE #( ITCAT   = 'P009'
                              ITOBJID = |{ CC_PART-PARTNUMBER }|
                              MATNR18 = |{ CC_PART-PARTNUMBER ALPHA = IN WIDTH = 18 }|
                              MATNR40 = |112233:MB| ).
            ENDIF.

            PERFORM PREPARE_ITEM_DETAIL CHANGING ITEM.

            SELECT SINGLE
              FROM @GO_ORDER->MT_VBAP_COM AS ITEMS
            FIELDS MAX( ITEMS~TASKNR ) AS TASKNR,
                   MAX( ITEMS~SORT_NR ) AS SORTNR
             WHERE JOBS = @JOB-JOBNR
              INTO ( @TASKNR, @SORTNR ).

            ITEM = VALUE #( LET ITEM_DESC = XCO_CP=>STRING( CC_PART-DESCRIPTION )
                            IN
                            BASE ITEM
                            CHGND               = 'I'
                            SLCTD_EXT           = 'X'
                            POSNR               = COND #( WHEN CC_PART-DMSEXTERNALID IS NOT INITIAL THEN CC_PART-DMSEXTERNALID )
                            JOBS                = JOB-JOBNR
                            TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOB-JOBNR ELSE TASKNR )
*                            TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN '000001' ELSE TASKNR )

                            ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                            ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                            ZZ_ITEM_ETAG        = REPLACE( VAL = CC_PART-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                            ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                            ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )

                            ITOBJID             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN |{ CC_PART-PARTNUMBER }|                       ELSE |{ MATERIAL_NUMBER }| )
                            MATNR40             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN '112233:MB'                                    ELSE |{ MATERIAL_NUMBER }| )
                            MATNR18             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN |{ CC_PART-PARTNUMBER ALPHA = IN WIDTH = 18 }| ELSE |{ MATERIAL_NUMBER }| )

**                           ITOBJID             = |{ CC_PART-PARTNUMBER }|
*                            MATNR40             = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PARTNUMBER }| )
*                            MATNR18             = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PARTNUMBER }| )

                            ARKTX               = CC_PART-DESCRIPTION
                            DESCR1              = ITEM_DESC->FROM( 1   )->TO( 40  )->VALUE
                            DESCR2              = ITEM_DESC->FROM( 41  )->TO( 80  )->VALUE
                            DESCR3              = ITEM_DESC->FROM( 81  )->TO( 120 )->VALUE
                            DESCR4              = ITEM_DESC->FROM( 121 )->TO( 160 )->VALUE

                            NETWR               = COND #( WHEN CC_PART-PRICENETVALUE   = 0 THEN 1 ELSE CC_PART-PRICENETVALUE )
                            BRTWR               = COND #( WHEN CC_PART-PRICEGROSSVALUE = 0 THEN 1 ELSE CC_PART-PRICEGROSSVALUE )
                            ZMENG               = CC_PART-QUANTITY
                            ZIEME               = 'EA'
                            VRKME               = 'EA'
                            MEINS               = 'EA'
                            KMEIN               = 'EA'
                            PRSOK               = 'X'
                            GEWEI               = 'KG'      " WEIGHT UNIT
                            SKTOF               = 'X'       " CASH DISCOUNT
                            MATKL               = '2000'    " Parts
                            KTGRM               = 'PT'      " Parts
            ).

*           Now we need to send cc-part the necessary sap details
            LO_XJS_PARTS->UPDATE_PARTS(
              EXPORTING
                COMPANY_CODE     = S_SYSTEM_MAP-BUKRS   " Company Code
                SERVER           = S_SYSTEM_MAP-SERVER  " Server
                IDENTIFIER       = CC_PART-IDENTIFIER
                REQUEST_BODY     = VALUE #(
                                            DMS_EXTERNAL_ID = CONDENSE( ITEM-POSNR )
                                            SEQUENCE_NUMBER = CONDENSE( ITEM-POSNR )
                                            PART_NUMBER     = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                            DESCRIPTION     = |{ ITEM-DESCR1 } { ITEM-DESCR2 } { ITEM-DESCR3 } { ITEM-DESCR4 }|
                                            CREATED_BY_ROLE = 'SERVICEADVISOR'
                )
              IMPORTING
                RESPONSE_SUCCESS = PART_RESPONSE_SUCCESS
                RESPONSE_ERROR   = PART_RESPONSE_ERROR
            ).
            IF PART_RESPONSE_SUCCESS IS NOT INITIAL.
              ITEM = VALUE #( BASE ITEM
                              ZZ_ITEM_ETAG        = REPLACE( VAL = PART_RESPONSE_SUCCESS-ETAG PCRE = '"' WITH = '' OCC = 0 )
                            ).
              APPEND ITEM TO GO_ORDER->MT_ITEM_DETAIL.
              PERFORM CALL_ORDER_ENGINE USING /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW ABAP_FALSE.
            ENDIF.
          ENDLOOP.
        ENDIF.
      ENDLOOP.
    ENDIF.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
    GO_ORDER->MS_DIALOG_CONTROL-OK_CODE     = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
    GO_ORDER->MS_ORD_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
  ENDFUNCTION.
