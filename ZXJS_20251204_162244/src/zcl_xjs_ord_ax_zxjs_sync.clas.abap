CLASS ZCL_XJS_ORD_AX_ZXJS_SYNC DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES IF_BADI_INTERFACE .
    INTERFACES /DBE/IF_OE_ACTION_EXE .

    CONSTANTS:
      BEGIN OF GC_ACTION,
        ATP              TYPE /DBE/OE_ACTION VALUE 'ATP',
        GDSMVT_CREATE    TYPE /DBE/OE_ACTION VALUE 'GDSMVT_CREATE',
        PROCUREMENT_SAVE TYPE /DBE/OE_ACTION VALUE 'PROCUREMENT_SAVE',
        CUST_APPROVAL_RQ TYPE /DBE/OE_ACTION VALUE 'CUST_APPROVAL_RQ',
        TIMEBOOK_CONFIRM TYPE /DBE/OE_ACTION VALUE 'TIMEBOOK_CONFIRM',
      END OF GC_ACTION .
    CONSTANTS:
      BEGIN OF GC_ITEM_STATUS,
        UNAVAILABLE TYPE STRING VALUE 'UNAVAILABLE',
        AVAILABLE   TYPE STRING VALUE 'AVAILABLE',
        PROCURED    TYPE STRING VALUE 'PROCURED',
        ISSUED      TYPE STRING VALUE 'ISSUED',
      END OF GC_ITEM_STATUS .
    DATA IDENTIFIER TYPE STRING .
    DATA:
      IDENTIFIER_LIST             TYPE TABLE OF STRING .
    DATA SEARCH_JOB_RESPONSE_SUCCESS TYPE ZXJST_T_JOB_GETALL_RES .
    DATA SEARCH_JOB_RESPONSE_ERROR TYPE ZXJST_TY_STD_RES_ERROR .
    DATA MT_JOB_DETAIL_INS TYPE /DBE/JOB_COM_TT .
    DATA MT_JOB_DETAIL_UPD TYPE /DBE/JOB_COM_TT .
    DATA MT_JOB_DETAIL_DEL TYPE /DBE/JOB_COM_TT .
    DATA MT_ITEM_DETAIL_INS TYPE /DBE/S_POS_TT .
    DATA MT_ITEM_DETAIL_UPD TYPE /DBE/S_POS_TT .
    DATA MT_ITEM_DETAIL_DEL TYPE /DBE/S_POS_TT .

    CLASS-METHODS CLASS_CONSTRUCTOR .
  PROTECTED SECTION.

  PRIVATE SECTION.

    TYPES:
      BEGIN OF TY_SYNC_ITEM,
        POSNR     TYPE /DBE/POSNR,
        ITEM      TYPE /DBE/S_POS,
        OPERATION TYPE ZXJST_T_OPERATION_RBI_RES,
        PART      TYPE ZXJST_T_PARTS_RBI_RES,
      END   OF TY_SYNC_ITEM .
    TYPES:
      TT_SYNC_ITEM TYPE TABLE OF TY_SYNC_ITEM WITH DEFAULT KEY .
    TYPES:
      BEGIN OF TY_SYNC_JOB,
        JOBNR TYPE /DBE/JOBNR,
        JOB   TYPE /DBE/JOB_COM,
        CC    TYPE ZXJST_T_CC_RBI_RES,
      END   OF TY_SYNC_JOB .
    TYPES:
      TT_SYNC_JOB TYPE TABLE OF TY_SYNC_JOB WITH DEFAULT KEY .
    TYPES:
      BEGIN OF TY_SYNC_SM,
        JOBNR TYPE /DBE/JOBNR,
        JOB   TYPE /DBE/JOB_COM,
        SM    TYPE ZXJST_T_SM_RBI_RES,
      END   OF TY_SYNC_SM .
    TYPES:
      TT_SYNC_SM TYPE TABLE OF TY_SYNC_SM WITH DEFAULT KEY .

    DATA MT_SYNC_ITEM TYPE TT_SYNC_ITEM .
    DATA MT_SYNC_JOB TYPE TT_SYNC_JOB .
    DATA MT_SYNC_SM TYPE TT_SYNC_SM .
    DATA MV_ACTION TYPE /DBE/OE_ACTION .
    DATA MO_ORD_OBJECT TYPE REF TO /DBE/CL_ORD_OBJECT .
    DATA MO_ORDER TYPE REF TO /DBE/CL_ORDER .
    DATA:
      MT_JOB_TYPE            TYPE TABLE OF ZXJS_JOB_TYPE .
    DATA MS_JOB_TYPE TYPE ZXJS_JOB_TYPE .
    DATA:
      MR_CC_JOB_TYPE TYPE RANGE OF /DBE/ORD_JOB_TYPE .
    DATA:
      MR_SM_JOB_TYPE TYPE RANGE OF /DBE/ORD_JOB_TYPE .
    DATA:
      MT_SYSTEM_MAP            TYPE TABLE OF ZXP_SYSTEM_MAP .
    DATA MS_SYSTEM_MAP TYPE ZXP_SYSTEM_MAP .
    DATA OWN_LOGICAL_SYSTEM TYPE TBDLS-LOGSYS .
    DATA MO_XJS_JOB TYPE REF TO ZCL_XJS_JOB .
    DATA MO_XJS_CC TYPE REF TO ZCL_XJS_CUSTOMER_CONCERNS .
    DATA MO_XJS_RCC TYPE REF TO ZCL_XJS_R_CUSTOMER_CONCERNS .
    DATA MO_XJS_SM TYPE REF TO ZCL_XJS_SERVICE_MEASURES .
    DATA MO_XJS_SP TYPE REF TO ZCL_XJS_SERVICE_PACKAGES .
    DATA MO_XJS_OPERATION TYPE REF TO ZCL_XJS_OPERATIONS .
    DATA MO_XJS_PART TYPE REF TO ZCL_XJS_PARTS .
    DATA MV_SAVE_SYNC TYPE XFELD VALUE ABAP_FALSE ##NO_TEXT.
    DATA MT_JOB_COM TYPE /DBE/JOB_COM_TT .
    DATA MT_JOB_DB TYPE /DBE/JOB_COM_TT .
    DATA MT_VBAP_COM TYPE /DBE/VBAP_COM_TT .
    DATA MT_VBAP_DB TYPE /DBE/VBAP_COM_TT .
    DATA MT_LTEXT_COM TYPE /DBE/LT_LTEXT_TT .
    DATA MT_LTEXT_DB TYPE /DBE/LT_LTEXT_TT .
    DATA MO_CL_ORD_TEXT TYPE REF TO /DBE/CL_ORD_TEXT .
    DATA MO_CL_LTEXT TYPE REF TO /DBE/CL_LTEXT .
    DATA GETBYID_RESPONSE_SUCCESS TYPE ZXJST_T_JOB_GET_RES .
    DATA GETBYID_RESPONSE_ERROR TYPE ZXJST_TY_STD_RES_ERROR .
    DATA MO_LOG TYPE REF TO /DBME/CMA_CL_X_LOG .
    DATA IS_RFC_CALL TYPE XFELD .

    METHODS REFRESH_MATERIAL_DATA
      CHANGING
        VALUE(CS_ITEM_DETAIL) TYPE /DBE/S_POS .
    METHODS EXTRACT_ETAG
      IMPORTING
        !IV_ETAG       TYPE STRING
      RETURNING
        VALUE(RV_ETAG) TYPE STRING .
    METHODS INITIALIZE_XJS_WORKSPACE .
    METHODS EXTRACT_LTEXT .
    METHODS UPDATE_XJS_JOB_FROM_ORDER .
    METHODS UPDATE_ORDER_HEADER .
    METHODS UPDATE_ORDER_CC .
    METHODS UPDATE_ORDER_SM .
    METHODS UPDATE_ORDER_ITEMS .
    METHODS SYNC_FROM_ORD_GET .
    METHODS BUILD_REQUEST_FOR_JOB_CREATE
      RETURNING
        VALUE(ORDER_REQUEST_BODY) TYPE ZXJST_T_JOB_POST_REQ .
    METHODS SET_XENTRY_DATA_FOR_ORDER
      IMPORTING
        VALUE(CREATE_RESPONSE_SUCCESS) TYPE ZXJST_T_JOB_POST_ENR_RES .
    METHODS INIT_ITEM_DETAIL
      IMPORTING
        VALUE(IV_NO_DELETE_ITEM_DETAIL) TYPE ABAP_BOOL
      CHANGING
        VALUE(CS_ITEM_DETAIL)           TYPE /DBE/S_POS .
    METHODS REFRESH_ITEM_DETAIL
      IMPORTING
        VALUE(IV_SPART)       TYPE /DBE/VBAK_COM-SPART
      CHANGING
        VALUE(CS_ITEM_DETAIL) TYPE /DBE/S_POS .
    METHODS DISPLAY_DETAIL_BALLOG
      IMPORTING
        !IV_DATA TYPE DATA .
    METHODS PREPARE_ITEM_DETAIL
      CHANGING
        VALUE(CS_ITEM_DETAIL) TYPE /DBE/S_POS .
    METHODS CALL_ORDER_ENGINE
      IMPORTING
        !IV_EVENT     TYPE /DBE/OE_EVENT
        !IV_NO_COMMIT TYPE ABAP_BOOL DEFAULT ABAP_FALSE .
    METHODS SYNC_ORDER_HEADER .
    METHODS SYNC_ORDER_CC .
    METHODS SYNC_ORDER_SM .
    METHODS IS_EDIT_MODE
      RETURNING
        VALUE(RV_RESULT) TYPE ABAP_BOOL .
    METHODS SET_EDIT_MODE .
    METHODS IS_JOB_EXISTS
      IMPORTING
        !IV_JOBNR        TYPE /DBE/JOBNR
      RETURNING
        VALUE(RV_EXISTS) TYPE ABAP_BOOL .
    METHODS DETERMINE_ITEM_STATUS
      IMPORTING
        !IV_ORDERID      TYPE /DBE/VBELN_VA
        !IV_ITEMNO       TYPE /DBE/POSNR
      RETURNING
        VALUE(RV_STATUS) TYPE STRING .
    METHODS GET_ITEM_STATUS
      IMPORTING
        !IV_ORDERID      TYPE /DBE/VBELN_VA
        !IV_ITEMNO       TYPE /DBE/POSNR
      RETURNING
        VALUE(RT_ITEMST) TYPE /DBE/OE_VBAPST_TT .
    METHODS CONV_STR2LTXT
      IMPORTING
        !IV_STRING TYPE STRING
      EXPORTING
        !ET_TLINE  TYPE TLINE_T .
    METHODS PREPARE_ITEM
      IMPORTING
        !IS_ITEM         TYPE /DBE/S_POS OPTIONAL
        !JOBNR           TYPE /DBE/JOBNR OPTIONAL
        !CC_IDENTIFIER   TYPE STRING
        !OPERATION       TYPE ZXJST_T_OPERATION_RBI_RES OPTIONAL
        !PART            TYPE ZXJST_T_PARTS_RBI_RES OPTIONAL
      RETURNING
        VALUE(RS_RESULT) TYPE /DBE/S_POS .
    METHODS PREPARE_JOB
      IMPORTING
        !JOB             TYPE /DBE/JOB_COM OPTIONAL
        !CC              TYPE ZXJST_T_CC_RBI_RES OPTIONAL
        !SMP             TYPE ZXJST_T_SM_RBI_RES_SMP OPTIONAL
        !SP              TYPE ZXJST_T_SP_RES OPTIONAL
        !PARENT_JOBNR    TYPE /DBE/JOBNR OPTIONAL
      RETURNING
        VALUE(RS_RESULT) TYPE /DBE/JOB_COM .
    METHODS PREPARE_JOB_FROM_SM
      IMPORTING
        !JOB             TYPE /DBE/JOB_COM OPTIONAL
        !SM              TYPE ZXJST_T_SM_RBI_RES OPTIONAL
        !SMP             TYPE ZXJST_T_SM_RBI_RES_SMP OPTIONAL
        !PARENT_JOBNR    TYPE /DBE/JOBNR OPTIONAL
      RETURNING
        VALUE(RS_RESULT) TYPE /DBE/JOB_COM .
    METHODS PROCESS_ITEM
      IMPORTING
        !IT_ITEM_DETAIL_INS TYPE /DBE/S_POS_TT OPTIONAL
        !IT_ITEM_DETAIL_UPD TYPE /DBE/S_POS_TT OPTIONAL
        !IT_ITEM_DETAIL_DEL TYPE /DBE/S_POS_TT OPTIONAL
      EXPORTING
        !ET_ITEM_DETAIL     TYPE /DBE/VBAP_COM_TT .
    METHODS PROCESS_JOB
      IMPORTING
        !IV_JOB_EVENT      TYPE /DBE/OE_EVENT OPTIONAL
        !IT_JOB_DETAIL_INS TYPE /DBE/JOB_COM_TT OPTIONAL
        !IT_JOB_DETAIL_UPD TYPE /DBE/JOB_COM_TT OPTIONAL
        !IT_JOB_DETAIL_DEL TYPE /DBE/JOB_COM_TT OPTIONAL
      EXPORTING
        !ET_JOB_DETAIL     TYPE /DBE/JOB_COM_TT .
    METHODS APPEND_LTEXT
      IMPORTING
        !IV_JOBNR    TYPE /DBE/JOBNR OPTIONAL
        !IV_POSNR    TYPE /DBE/POSNR OPTIONAL
        !IV_STRING   TYPE STRING
        !IV_TDOBJECT TYPE TDOBJECT
        !IV_TDID     TYPE TDID .
    METHODS UPDATE_LTEXT
      IMPORTING
        !IT_LTEXT_COM TYPE /DBE/LT_LTEXT_COM_TT .
    METHODS ROLLBACK
      IMPORTING
        VALUE(ERROR_RESPONSE) TYPE DATA OPTIONAL .
    METHODS GET_NEXT_JOBNR .
ENDCLASS.



CLASS ZCL_XJS_ORD_AX_ZXJS_SYNC IMPLEMENTATION.


  METHOD /DBE/IF_OE_ACTION_EXE~EXECUTION.
*& ------------------------------------------------------------------- *
    DATA: LO_SRS        TYPE REF TO /DBE/CL_ORD_SRS_ORDER,
          LV_DUMMY,
          LV_INIT       TYPE XFELD,
          MESSAGE       TYPE STRING,
          ITEM          TYPE /DBE/VBAP_COM,
          LT_RETURN     TYPE BAPIRET2_T,
          IDENTIFIER    TYPE STRING,
          ET_IDENTIFIER TYPE TABLE_OF_STRINGS,
          LV_OK_CODE    LIKE SY-UCOMM.

    FIELD-SYMBOLS: <JOB>  TYPE /DBE/JOB_COM,
                   <TASK> TYPE /DBE/TASK_COM.
*& ------------------------------------------------------------------- *
    "Getting the full current call stack
    DATA(CALL_STACK) = XCO_CP=>CURRENT->CALL_STACK->FULL( ).

    "Creating a format for the call stack
    "In the example, an ADT debugger-like style is used
    DATA(FORMAT) = XCO_CP_CALL_STACK=>FORMAT->ADT(
      )->WITH_LINE_NUMBER_FLAVOR( XCO_CP_CALL_STACK=>LINE_NUMBER_FLAVOR->SOURCE ).

    "Retrieving the full call stack as text, e.g. so that it can be output
    "or written somewhere
    DATA(CALL_STACK_AS_TEXT) = CALL_STACK->AS_TEXT( FORMAT ).

    "Extracting the call stack based on specifications
    "You can specify the extractions using from/to and
    "further detailing out the kinds of extractions
    "such as the position or the first/last occurrence
    "of a specific line pattern.
    "In the example, a line pattern is created (method that
    "starts with a specific pattern). The extracting should
    "go up to the last occurrence of this pattern. It is
    "started at position 1.
    DATA(LINE_PATTERN) = XCO_CP_CALL_STACK=>LINE_PATTERN->METHOD(
      )->WHERE_CLASS_NAME_STARTS_WITH( '/DBME/MD8' ).
*    DATA(LINE_PATTERN1) = XCO_CP_CALL_STACK=>LINE_PATTERN->METHOD(
*      )->WHERE_CLASS_NAME_MATCHES( IV_CLASS_NAME_PATTERN        = '/DBME/MD8'
*                                   IO_REGULAR_EXPRESSION_ENGINE = XCO_REGULAR_EXPRESSION=>ENGINE->DEFAULT
*      ).
    DATA(EXTRACTED_CALL_STACK_AS_TEXT) = CALL_STACK->FROM->POSITION( 1
      )->TO->LAST_OCCURRENCE_OF( LINE_PATTERN )->AS_TEXT( FORMAT )->GET_LINES( )->VALUE.

    LOOP AT EXTRACTED_CALL_STACK_AS_TEXT INTO DATA(LINE).
      IF LINE CS 'MD8' OR
         LINE CS 'MMA' OR
         LINE CS 'SRS'.
        IS_RFC_CALL = ABAP_TRUE.
        EXIT.
      ENDIF.
    ENDLOOP.
*& ------------------------------------------------------------------- *
    MO_ORDER ?= IO_ORD_OBJECT.
    CHECK MO_ORDER->MS_VBAK_COM-VBELN IS NOT INITIAL.

    SELECT SINGLE
      FROM ZXP_INT_SCENARIO
    FIELDS *
      WHERE ORDER_TYPE = @MO_ORDER->MS_VBAK_COM-H_AUFART
      INTO @DATA(INTEGRATION_SCENARIO).

    CASE INTEGRATION_SCENARIO-APPLICATION_TYPE.
      WHEN 'XJS'.
        BREAK-POINT ID ZXJS.

        MO_LOG = /DBME/CMA_CL_X_LOG=>CREATE( ).

        MOVE-CORRESPONDING:
          MO_ORDER->MS_OE_CONTROL         TO MO_ORDER->MS_DIALOG_CONTROL,
          MO_ORDER->MS_ORD_DIALOG_CONTROL TO MO_ORDER->MS_DIALOG_CONTROL.

        INITIALIZE_XJS_WORKSPACE( ).
        EXTRACT_LTEXT( ).
        CLEAR: ITEM, LT_RETURN[].
*& ------------------------------------------------------------------- *
*& ------------------------------------------------------------------- *
        IF ( MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE OR
             MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE OR
             MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).

          CASE MO_ORDER->MS_OE_CONTROL-EVENT.
            WHEN 'ORD_GET'.       " SYNC AT THE MOMENT OF OPENING

              IF MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER IS NOT INITIAL.
                SYNC_FROM_ORD_GET( ).
                CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
              ENDIF.
*& ------------------------------------------------------------------- *
            WHEN 'ORD_SAVE'.
              CASE MO_ORDER->MS_DIALOG_CONTROL-ACTVT.
                WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE OR
                     /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY.

                  IF SY-TCODE IS NOT INITIAL.

                    DATA: LINK_RESPONSE_SUCCESS TYPE  ZXJST_T_ORDER_UPDT_RES,
                          LINK_RESPONSE_ERROR   TYPE  ZXJST_TY_STD_RES_ERROR.

                    CALL FUNCTION 'ZXJS_LINK_JOB'
                      EXPORTING
                        IO_ORDER_NUMBER          = MO_ORDER->MS_VBAK_DB-VBELN
                        IO_ORDER                 = MO_ORDER
                      IMPORTING
                        RESPONSE_SUCCESS         = LINK_RESPONSE_SUCCESS
                        RESPONSE_ERROR           = LINK_RESPONSE_ERROR
                      EXCEPTIONS
                        SYSTEM_MAPPING_NOT_FOUND = 1
                        NO_LINE_SELECTED         = 2
                        MULTIPLE_LINE_SELECTED   = 3
                        XJS_JOB_ALREADY_EXISTS   = 4
                        OTHERS                   = 5.
                    IF SY-SUBRC = 3.

                      " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                      ROLLBACK( ).

                    ELSEIF SY-SUBRC = 2.

                      " Should Create a new XJS Job
                      MO_XJS_JOB->CREATE_V2_JOB_WITH_ENRICHMENT(
                        EXPORTING
                          COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                          SERVER           = MS_SYSTEM_MAP-SERVER
                          REQUEST_BODY     = BUILD_REQUEST_FOR_JOB_CREATE( )
                        IMPORTING
                          RESPONSE_SUCCESS = DATA(CREATE_RESPONSE_SUCCESS)
                          RESPONSE_ERROR   = DATA(CREATE_RESPONSE_ERROR)
                      ).
                      IF CREATE_RESPONSE_ERROR IS NOT INITIAL.
                        " DISPLAY_DETAIL_BALLOG( IV_DATA = CREATE_RESPONSE_ERROR ).
                        MESSAGE |{ CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION } - { CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-REMEDIATION }| TYPE 'I' DISPLAY LIKE 'E'.
                      ELSE.

                        " DISPLAY_DETAIL_BALLOG( IV_DATA = CREATE_RESPONSE_SUCCESS ).
                        " USING THE RESPONSE BODY TO ADD XENTRY DETAIL IN VSS ORDER
                        SET_XENTRY_DATA_FOR_ORDER( CREATE_RESPONSE_SUCCESS = CREATE_RESPONSE_SUCCESS ).
                        " A New XJS Job &1 Is Created And Linked To VSS Order &2
                        MESSAGE S016(ZXJS) WITH CREATE_RESPONSE_SUCCESS-JOB-IDENTIFIER CREATE_RESPONSE_SUCCESS-JOB-ORDER-ORDERID.
                        MO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
                        MO_ORDER->MO_BAL->SAVE( ).
                        CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
                      ENDIF.
                    ENDIF.

                  ELSE.
*                    COMING FROM TO DO BASKET ( SRS APPOINTMENT ) / MOBILE SERVICE APPLICATION

                    " Should Create a new XJS Job
                    MO_XJS_JOB->CREATE_V2_JOB_WITH_ENRICHMENT(
                      EXPORTING
                        COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                        SERVER           = MS_SYSTEM_MAP-SERVER
                        REQUEST_BODY     = BUILD_REQUEST_FOR_JOB_CREATE( )
                      IMPORTING
                        RESPONSE_SUCCESS = CREATE_RESPONSE_SUCCESS
                        RESPONSE_ERROR   = CREATE_RESPONSE_ERROR
                    ).
                    IF CREATE_RESPONSE_ERROR IS NOT INITIAL.
                      " DISPLAY_DETAIL_BALLOG( IV_DATA = CREATE_RESPONSE_ERROR ).
                      MESSAGE |{ CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION } - { CREATE_RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-REMEDIATION }| TYPE 'I' DISPLAY LIKE 'E'.
                    ELSE.

                      " DISPLAY_DETAIL_BALLOG( IV_DATA = CREATE_RESPONSE_SUCCESS ).
                      " USING THE RESPONSE BODY TO ADD XENTRY DETAIL IN VSS ORDER
                      SET_XENTRY_DATA_FOR_ORDER( CREATE_RESPONSE_SUCCESS = CREATE_RESPONSE_SUCCESS ).
                      " A New XJS Job &1 Is Created And Linked To VSS Order &2
                      MESSAGE S016(ZXJS) WITH CREATE_RESPONSE_SUCCESS-JOB-IDENTIFIER CREATE_RESPONSE_SUCCESS-JOB-ORDER-ORDERID.
                      MO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
                      MO_ORDER->MO_BAL->SAVE( ).
                      CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
                    ENDIF.

                  ENDIF.


                WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_DISPLAY.
                WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE.

                  " Attempt XJS Update on all levels if VSS Order is linked to an Job
                  IF MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER IS NOT INITIAL.
                    UPDATE_XJS_JOB_FROM_ORDER( ).
                    CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
                  ENDIF.

                WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_DELETE.
                WHEN OTHERS.
              ENDCASE.
            WHEN 'ORD_CLOSE'.      " CANCEL JOB

            WHEN 'BILLING_CREATE'. " ARCHIVE JOB AFTER ORDER INVOICING
            WHEN 'ORD_DELETE'.     " DELETE JOB
              MO_XJS_JOB->DELETE_V2_JOB_BY_ID(
                EXPORTING
                  COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                  SERVER           = MS_SYSTEM_MAP-SERVER
                  IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )
                IMPORTING
                  RESPONSE_SUCCESS = DATA(DELETE_RESPONSE_SUCCESS)
                  RESPONSE_ERROR   = DATA(DELETE_RESPONSE_ERROR)
              ).
              IF DELETE_RESPONSE_ERROR IS NOT INITIAL.
                CV_SUCCESS = ABAP_FALSE.
                " Couldn't delete XJS Job &1 linked to the order, please try again.
                MESSAGE E019(ZXJS) WITH MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER.
              ELSE.
                " XJS Job &1 linked to order &2 deleted!
                MESSAGE S020(ZXJS) WITH MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER MO_ORDER->MS_VBAK_COM-VBELN.
                MO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
                MO_ORDER->MO_BAL->SAVE( ).

                CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
              ENDIF.
*& ------------------------------------------------------------------- *
            WHEN OTHERS.
          ENDCASE.
        ELSE.
        ENDIF.
*& ------------------------------------------------------------------- *
    ENDCASE.
  ENDMETHOD.


  METHOD BUILD_REQUEST_FOR_JOB_CREATE.

    ORDER_REQUEST_BODY = VALUE #(

                                  " The license plate number of the job’s associated vehicle. Must be provided if 'finOrVin' is not. Can be up to 20 characters long, Size must be between 0 and 20 inclusive
                                  LICENSE_PLATE_NUMBER       = COND #( WHEN MO_ORDER->MS_VBAK_COM-LICPL IS NOT INITIAL THEN CONDENSE(  MO_ORDER->MS_VBAK_COM-LICPL ) )

                                  " The client or service consumer who requested the creation of the job. The initiator of the job is set to DMS if the job is created by a Dealer Management System
                                  " (the caller must have the role RETACC.XJS4D or RETACC.DMS), even if an initiator is provided in the request.
                                  " Valid values: RECEPTION,OAB,OAR,EREPKO,DMS,XIW,OFFER,BP,RAPIT,ORDER,XRD,TIPSM,ECE
                                  INITIATOR                  = 'DMS' " MEANS CREATED BY SAP VSS

                                  " The distance unit which should be used by the job. Valid values: KM, MI, M
                                  DISTANCE_UNIT              = 'KM' "

                                  " The FIN or VIN of the job’s associated vehicle. Must be provided if 'licensePlateNumber' is not. Must be valid FIN or VIN (17 characters), Size must be between 0 and 17 inclusive
                                  FIN_OR_VIN                 = COND #( WHEN MO_ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL THEN CONDENSE( MO_ORDER->MS_VBAK_COM-VHVIN ) ) "

                                  " Indicates whether prices for this job should be displayed in XENTRY Portal as net- or gross-prices.
                                  " Changing the value, does not calculate the stored prices based on local taxes.
                                  " Valid values: GROSS, NET
                                  GROSS_NET_INDICATOR        = 'GROSS' "

                                  " An offer is transferred to a job including some offer prices for service packages. The offer price is only a gross price.
                                  " When transferring a service package to DMS with DMS 1.4.6 only net prices can be transferred.
                                  " The offer gross price is never transferred in DMS 1.4.6. When this flag is set to true, each application has the possibility to give the user a hint
                                  " before transferring a job to DMS that the user has to transfer the price manually. After the transfer is done the flag has to be set to false, to
                                  " avoid the same message when transferring to dms again.
                                  OFFER_PRICE_LOCKED         = 'false' "

                                  " Specifies if an application uses this job as part of an automatic job exchange between XJS and DMS.
                                  " The field is only useful for jobs in outlets that are using the DMS1.4.6 oir DMS2.4 interface,
                                  " but not for the XJS4D interfaceThe value should only be set to true after discussing the usage with the XJS-Team.
                                  AUTOMATIC_TRANSFER         = 'false' "

                                  " The currency code of this job. E.g. EUR, USD,…​. Changing the value does not change the stored prices by current exchange rate.
                                  CURRENCY                   = MO_ORDER->MS_VBAK_COM-WAERK

                                  " Warranty code, that is used to determine warranty start date and DSB capability, Any other input is checked against the dcxGSSNWarrantCode-list
                                  " of outlet context call to the frame service.
                                  " In case a warranty code is provided that is not in this list, the error 'XJS_INVALID_WARRANTY_CODE' is returned.
                                  WARRANTY_CODE              = ''

                                  " The state of the job. Once the job is in state ARCHIVED, the state cannot be changed.
                                  " Valid values: ACCEPTANCE_DATE_PENDING, ACCEPTANCE_DATE_CONFIRMED, ACCEPTANCE_PREPARED, ACCEPTANCE_COMPLETED, VEHICLE_REPAIR_STARTED,
                                  " VEHICLE_REPAIR_COMPLETED, VEHICLE_READY_FOR_PICKUP, ACTIVITY_COMPLETED
                                  STATE                      = 'ACCEPTANCE_DATE_PENDING'

                                  " The group of associated certified technicians that is responsible for the acceptance of the vehicle. The groups are managed in XENTRY workshop.
                                  CERTIFIED_TECHNICIAN_GROUP = ''

                                  " The associated certified service advisor that is responsible for the acceptance of the vehicle.
                                  CERTIFIED_SERVICE_ADVISOR  = VALUE #( IDENTIFICATION = '' FIRST_NAME = '' LAST_NAME = '' )

                                  " The associated certified technician that is responsible for the acceptance of the vehicle.
                                  CERTIFIED_TECHNICIAN       = VALUE #( IDENTIFICATION = '' FIRST_NAME = '' LAST_NAME = '' )

                                  " The State of the job in me connect.
                                  ME_CONNECT_STATE           = 'NONE'

                                  " References of external systems.
                                  EXTERNAL_REFERENCES        = VALUE #( )

                                  ORDER                      = ZCL_XJS_JOB=>GET_VSS_ORDER_HEADER( ORDER_NUMBER = MO_ORDER->MS_VBAK_COM-VBELN ORDER = MO_ORDER )

                                  CUSTOMER                   = ZCL_XJS_JOB=>GET_VSS_ORDER_CUSTOMER_INFO( CUSTOMER_NUMBER = MO_ORDER->MS_VBAK_COM-PARTNER ORDER = MO_ORDER )

                                  BASIC_AND_MAINTENANCE_DATA = ZCL_XJS_JOB=>GET_VSS_ORDER_BAM( ORDER_NUMBER = MO_ORDER->MS_VBAK_COM-VBELN ORDER = MO_ORDER )

                                  VEHICLE                    = ZCL_XJS_JOB=>GET_VSS_ORDER_VEHICLE( ORDER_NUMBER = MO_ORDER->MS_VBAK_COM-VBELN ORDER = MO_ORDER )

                                  CUSTOMER_CONCERNS          = VALUE #(
                                                                        FOR JOB IN MO_ORDER->MT_JOB_COM
                                                                        WHERE ( JOBNR <> '000000' AND REJECTED = SPACE ) " It should not be allowed to save an order with items assigned to job 0
                                                                       (
                                                                         TITLE                          = |{ CONDENSE( JOB-DESCR1 ) } { CONDENSE( JOB-DESCR2 ) } { CONDENSE( JOB-DESCR3 ) } { CONDENSE( JOB-DESCR4 ) }| "
                                                                         TYPE                           = COND #( " VALID VALUES: UNASSIGNED, COMPLAINT, MAINTENANCE, CUSTOMER_REQUEST
                                                                                                                  WHEN JOB-ZZ_CC_TYPE = '1' THEN 'UNASSIGNED'
                                                                                                                  WHEN JOB-ZZ_CC_TYPE = '2' THEN 'MAINTENANCE'
                                                                                                                  WHEN JOB-ZZ_CC_TYPE = '3' THEN 'COMPLAINT'
                                                                                                                  WHEN JOB-ZZ_CC_TYPE = '4' THEN 'CUSTOMER_REQUEST'
                                                                                                                  ELSE 'UNASSIGNED'
                                                                                                                )
                                                                         ORIGIN                         = 'DMS'                            "
                                                                         LAST_STATUS_ORIGIN             = 'DMS'                            "
                                                                         LAST_STATUS_COMMENT            = ''                               "
                                                                         DMS_EXTERNAL_ID                = CONDENSE( JOB-JOBNR )            "
                                                                         CONFIRMATION_STATUS            = 'OPEN'                           "
                                                                         CONFIRMATION_METHOD            = ''                               " SIGNATURE

*                                                                        Z001  XPP - Customer Statement
                                                                         CUSTOMER_STATEMENT_NOTE        = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z001' ] )
                                                                                                                  THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                                                                      FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z001' ]-TLINES
                                                                                                                                      NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                                                                    )
                                                                         )                               "
*                                                                        Z002  XPP - Cause
                                                                         CAUSE                          = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z002' ] )
                                                                                                                  THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                                                                      FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z002' ]-TLINES
                                                                                                                                      NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                                                                    )
                                                                         )                             "
*                                                                        Z003  XPP - Correction
                                                                         CORRECTION                     = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z003' ] )
                                                                                                                  THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                                                                      FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z003' ]-TLINES
                                                                                                                                      NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                                                                    )
                                                                         )                                "

                                                                         REMEDY                         = COND #( WHEN LINE_EXISTS( MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z003' ] )
                                                                                                                  THEN REDUCE STRING( INIT LV_ACC TYPE STRING
                                                                                                                                      FOR LS_LINE IN MT_LTEXT_COM[ TDOBJECT = '/DBE/O_JOB' TDNAME = |{ JOB-VBELN }{ JOB-JOBNR }| TDID = 'Z003' ]-TLINES
                                                                                                                                      NEXT LV_ACC = |{ LV_ACC } { LS_LINE-TDLINE }|
                                                                                                                                    )
                                                                         )                                "
                                                                         COMMENT                        = |Created by user: { TO_LOWER( SY-UNAME ) }|                                                                   "
                                                                         DAMAGE_KEY_CODE                = |{ JOB-Z_WTY_TYPE }{ JOB-Z_DMG_CODE }|                               "
                                                                         DAMAGE_KEY_DEFECT_TYPE_DESCRIP = |{ JOB-Z_DMG_TEXT }|                                                 "

*                                                                        Valid values: PARTS_NOT_AVAILABLE,PENDING_TIPS_CASE,MISSING_SOFTWARE_UPDATE,MISSING_WORKSHOP_CAPACITY,PENDING_FINANCIAL_CONFIRMATION_FROM_INSURANCE,
*                                                                                      PENDING_FINANCIAL_CONFIRMATION_FROM_CUSTOMER
*                                                                         VEHICLE_REPAIR_IS_BLOCKED_BY   = '' "
                                                                         WORK_ITEM_STATUS               = 'OPEN'                           " Valid values: OPEN, IN_PROGRESS, BLOCKED, COMPLETED, N_A
                                                                         REPAIR_PAUSED                  = ''                               "
                                                                         CERTIFIED_TECHNICIAN_GROUP     = ''                               "
                                                                         CERTIFIED_TECHNICIAN           = VALUE #(
                                                                                                                   IDENTIFICATION = ''
                                                                                                                   FIRST_NAME     = ''
                                                                                                                   LAST_NAME      = ''
                                                                                                                 )
                                                                         EXTERNAL_REFERENCES            = VALUE #(
*                                                                                                                   ( ORIGIN = '' REFERENCE = '' )
                                                                                                                 )
                                                                         ESKULAB_DECISION               = VALUE #(
                                                                                                                   AUTHORIZATION_NUMBER   = ''
                                                                                                                   VALID_TO_MILEAGE_UNIT  = ''
                                                                                                                   VALID_TO_MILEAGE       = ''
                                                                                                                   DAMAGE_POSITION_STATUS = ''
                                                                                                                   VALID_TO_DATE          = ''
                                                                                                                 )
                                                                         OPERATIONS                     = ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = JOB-JOBNR ORDER = MO_ORDER )
                                                                         PARTS                          = ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = JOB-JOBNR ORDER = MO_ORDER )
                                                                       )
                                                                      )
    ).

    IF MO_ORDER->MS_VBAK_COM-VHVIN IS INITIAL AND
       MO_ORDER->MS_VBAK_COM-LICPL IS INITIAL.
*     No License Plate or VIN Number Provided to create a correct Xentry Job
      MESSAGE I015(ZXJS).
      MO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
      MO_ORDER->MO_BAL->SAVE( ).
    ENDIF.

  ENDMETHOD.


  METHOD EXTRACT_ETAG.

    RV_ETAG = REPLACE( VAL = IV_ETAG PCRE = '"' WITH = '' OCC = 0 ).

  ENDMETHOD.


  METHOD INITIALIZE_XJS_WORKSPACE.

    MO_XJS_JOB       = ZCL_XJS_JOB=>GET_INSTANCE( ).
    MO_XJS_CC        = ZCL_XJS_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
    MO_XJS_RCC       = ZCL_XJS_R_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
    MO_XJS_SM        = ZCL_XJS_SERVICE_MEASURES=>GET_INSTANCE( ).
    MO_XJS_SP        = ZCL_XJS_SERVICE_PACKAGES=>GET_INSTANCE( ).
    MO_XJS_OPERATION = ZCL_XJS_OPERATIONS=>GET_INSTANCE( ).
    MO_XJS_PART      = ZCL_XJS_PARTS=>GET_INSTANCE( ).

    CALL FUNCTION 'OWN_LOGICAL_SYSTEM_GET'
      IMPORTING
        OWN_LOGICAL_SYSTEM = OWN_LOGICAL_SYSTEM.

    SELECT
      FROM ZXP_SYSTEM_MAP
    FIELDS *
     WHERE SYSID = @OWN_LOGICAL_SYSTEM
       AND BUKRS = @MO_ORDER->MS_VBAK_COM-BUKRS_VF
      INTO CORRESPONDING FIELDS OF TABLE @MT_SYSTEM_MAP.
    IF MT_SYSTEM_MAP IS INITIAL.
*     System Mapping is missing, Please Perform this Configuration First!
      MESSAGE I003(ZXJS) DISPLAY LIKE 'W'.
*      Try to raise in the bal log
      MO_ORDER->MO_BAL->ADD_SYMESSAGE(
        EXPORTING
          IS_CONTEXT = VALUE #(
                                TABNAME = 'ZXP_SYSTEM_MAP'
                                VALUE   = |{ OWN_LOGICAL_SYSTEM }|
                              )
      ).
    ELSE.
      IF LINE_EXISTS( MT_SYSTEM_MAP[ IS_DEFAULT = 'X' ] ).
        MS_SYSTEM_MAP = MT_SYSTEM_MAP[ IS_DEFAULT = 'X' ].
      ELSEIF LINE_EXISTS( MT_SYSTEM_MAP[ IS_DEFAULT = ' ' ] ).
        MS_SYSTEM_MAP = MT_SYSTEM_MAP[ IS_DEFAULT = ' ' ].
      ENDIF.

      SELECT
        FROM ZXJS_JOB_TYPE
      FIELDS *
       WHERE COMPANY_CODE = @MO_ORDER->MS_VBAK_COM-BUKRS_VF
         AND SERVER       = @MS_SYSTEM_MAP-SERVER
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

  ENDMETHOD.


  METHOD INIT_ITEM_DETAIL.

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
    LO_ORD_CUSTOMIZING ?= MO_ORDER->OBJECT_GET(
      IV_CLASSNAME = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME
      IV_KEY       = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_KEY ).
    IF LO_ORD_CUSTOMIZING IS NOT BOUND.
      MESSAGE X030(/DBE/OE) WITH /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME.
    ENDIF.

    CLEAR CS_ITEM_DETAIL.

    IF MO_ORDER->MS_DIALOG_CONTROL-POSNR IS NOT INITIAL.
      READ TABLE MO_ORDER->MT_ITEM_DETAIL INTO CS_ITEM_DETAIL
        WITH KEY POSNR = MO_ORDER->MS_DIALOG_CONTROL-POSNR.
    ELSE.
      READ TABLE MO_ORDER->MT_ITEM_DETAIL INTO CS_ITEM_DETAIL INDEX 1.
    ENDIF.
    IF SY-SUBRC <> 0.
      REFRESH_ITEM_DETAIL(
        EXPORTING
          IV_SPART       = IV_SPART                 " Division
        CHANGING
          CS_ITEM_DETAIL = CS_ITEM_DETAIL           " Structure for Items in Order Processing
      ).

      IF CS_ITEM_DETAIL-POSNR IS INITIAL.
        LV_INIT_ITEM = ABAP_TRUE.
        CALL METHOD MO_ORDER->GET_NEXT_POSNR
          RECEIVING
            RV_POSNR = CS_ITEM_DETAIL-POSNR.
      ENDIF.

*--> clear selected flag
      CALL METHOD MO_ORDER->RESET_EXT_SLCTD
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
*     because of possible duplicate records in ct_item_detail, they must be deleted,
*     otherwise the error /DBE/COMMON 562 is raised
      LV_FIRST_INITIAL = ABAP_TRUE.                         "N:1615583
      LOOP AT MO_ORDER->MT_ITEM_DETAIL INTO LS_ITEM_DETAIL.
        IF LS_ITEM_DETAIL-ITOBJID IS INITIAL.
          IF LV_FIRST_INITIAL = ABAP_TRUE.
            LV_FIRST_INITIAL = ABAP_FALSE.
            CONTINUE.
          ENDIF.
          DELETE MO_ORDER->MT_ITEM_DETAIL INDEX SY-TABIX.
        ENDIF.
      ENDLOOP.                                              "N:1615583

      IF IV_NO_DELETE_ITEM_DETAIL IS INITIAL.               "N:2061721
        DELETE MO_ORDER->MT_ITEM_DETAIL INDEX 1.
      ELSE.
        DELETE MO_ORDER->MT_ITEM_DETAIL WHERE POSNR IS INITIAL.
      ENDIF.
    ENDIF.

*--> initialize structure CS_ITEM_DETAIL with order-header data
*    (first call of item detail screen)
    IF CS_ITEM_DETAIL-AUFART IS INITIAL.
      LV_ITCAT = CS_ITEM_DETAIL-ITCAT.
      CLEAR CS_ITEM_DETAIL.
      MOVE-CORRESPONDING MO_ORDER->MS_VBAK_COM TO CS_ITEM_DETAIL.
      CLEAR CS_ITEM_DETAIL-NETWR.
      CLEAR CS_ITEM_DETAIL-VGUID.                           "N.2254274
      CS_ITEM_DETAIL-ITCAT = LV_ITCAT.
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
      CALL METHOD MO_ORDER->GET_NEXT_POSNR
        RECEIVING
          RV_POSNR = CS_ITEM_DETAIL-POSNR.
    ENDIF.

*--> initialize the item category; the item category could be initial
*    at the first screen call when no initial item category in the
*    screen control customizing was maintained
    IF CS_ITEM_DETAIL-ITCAT IS INITIAL.

      CALL FUNCTION '/DBE/ORD_DB_READ_VALID_ITCAT'
        EXPORTING
          IV_AUFART               = MO_ORDER->MS_VBAK_COM-AUFART
          IS_VBAK                 = MO_ORDER->MS_VBAK_COM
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
          IV_AUFART               = MO_ORDER->MS_VBAK_COM-AUFART
          IS_VBAK                 = MO_ORDER->MS_VBAK_COM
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

    IF MO_ORDER->MS_VBAK_COM-ENGINE = 'FO'.
      "fill job number in case of fleet vehicle and model
      READ TABLE MO_ORDER->MT_VBAP_COM TRANSPORTING NO FIELDS WITH KEY POSNR = CS_ITEM_DETAIL-POSNR.
      IF SY-SUBRC <> 0.
        "it's a new item
        TRY.
            IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE( CS_ITEM_DETAIL-ITCAT ) = ABAP_TRUE OR
               LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL( CS_ITEM_DETAIL-ITCAT )   = ABAP_TRUE.
              IF CS_ITEM_DETAIL-JOBS IS INITIAL OR
                 CS_ITEM_DETAIL-JOBS = '0'      OR
                 CS_ITEM_DETAIL-JOBS = '000000'.
                CS_ITEM_DETAIL-JOBS = MO_ORDER->GET_NEXT_JOBNR( ).
              ELSE.
                READ TABLE MO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
                IF SY-SUBRC <> 0.
                  CS_ITEM_DETAIL-JOBS = MO_ORDER->GET_NEXT_JOBNR( ).
                ENDIF.
              ENDIF.
            ELSE.
              IF NOT ( CS_ITEM_DETAIL-JOBS IS INITIAL OR
                       CS_ITEM_DETAIL-JOBS = '0'      OR
                       CS_ITEM_DETAIL-JOBS = '000000').
                "check if job exist otherwise delete
                READ TABLE MO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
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
      LO_ORD_PRICING ?= MO_ORDER->OBJECT_GET(
        IV_CLASSNAME = /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME
        IV_KEY       = /DBE/CL_ORD_PRICING=>CV_OBJECT_KEY
      ).
      IF LO_ORD_PRICING IS NOT BOUND.
        MESSAGE A030(/DBE/OE) WITH /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME.
      ENDIF.

      LT_INSTANCE_PRICING  = LO_ORD_PRICING->INSTANCE_GET_ALL( ).

      MOVE-CORRESPONDING CS_ITEM_DETAIL TO LS_VBAP.
      LS_VBAK = MO_ORDER->MS_VBAK_COM.

      CALL FUNCTION '/DBE/MAP_KOMV_TO_COND_FIELDS'
        EXPORTING
          IT_INSTANCE_PRICING = LT_INSTANCE_PRICING
        CHANGING
          CS_VBAK             = LS_VBAK
          CS_VBAP             = LS_VBAP.

      CS_ITEM_DETAIL = LS_VBAP.
    ENDIF.

  ENDMETHOD.


  METHOD REFRESH_ITEM_DETAIL.
    DATA LO_CL_ORD_TEXT     TYPE REF TO /DBE/CL_ORD_TEXT.
    DATA LV_DUMMY           TYPE C.                         "#EC NEEDED
    DATA LC_ACC             TYPE CHAR01 VALUE 'A'.
    DATA LO_ORD_CUSTOMIZING TYPE REF TO /DBE/CL_ORD_CUSTOMIZING.
    DATA LS_ITCAT           TYPE /DBE/C_ITCAT.

*--> Get the instance of /DBE/cl_ord_customizing.
    LO_ORD_CUSTOMIZING ?= MO_ORDER->OBJECT_GET(
      IV_CLASSNAME = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME
      IV_KEY       = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_KEY ).

    IF LO_ORD_CUSTOMIZING IS NOT BOUND.
      MESSAGE E030(/DBE/OE) WITH /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME INTO LV_DUMMY.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
              WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.

* division of order header is filled always as default division          "N:1346696
    CS_ITEM_DETAIL-SPART = IV_SPART.

    CALL FUNCTION '/DBE/ORD_UI_REFRESH_ITEM_DET'
      CHANGING
        CS_ITEM_DETAIL = CS_ITEM_DETAIL.

* refresh the long text instance for the item which
* belongs to the item_detail
* when changing the pstyv
*--> Get the instance of /DBE/cl_ord_text. Here are kept all texts
*    instances
    IF LO_CL_ORD_TEXT IS NOT BOUND.
      LO_CL_ORD_TEXT ?= MO_ORDER->OBJECT_GET(
        IV_CLASSNAME = /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME
        IV_KEY       = /DBE/CL_ORD_TEXT=>CV_OBJECT_KEY ).
      IF LO_CL_ORD_TEXT IS NOT BOUND.
        MESSAGE E030(/DBE/OE) WITH /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME
          INTO LV_DUMMY.
        MO_ORDER->BAL_ADD_SYMESSAGE( ).
      ELSE.
        CLEAR LO_CL_ORD_TEXT->MS_LTEXT_DETAIL.
      ENDIF.
    ENDIF.

    IF CS_ITEM_DETAIL-ITCAT IS NOT INITIAL.
      TRY.
          LS_ITCAT = LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->GET_ITEM_CATEGORY( CS_ITEM_DETAIL-ITCAT ).
          CS_ITEM_DETAIL-PSTYV  = LS_ITCAT-PSTYV.
          CS_ITEM_DETAIL-PSTYLE = LS_ITCAT-PSTYLE.
*       fill Purchase Requisition Document Type (BSART)
          CS_ITEM_DETAIL-BSART  = LS_ITCAT-BSART.
          IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE_ACCESSORIES( CS_ITEM_DETAIL-ITCAT ) EQ ABAP_TRUE OR
             LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL_ACCESSORIES( CS_ITEM_DETAIL-ITCAT ) EQ ABAP_TRUE.
            CS_ITEM_DETAIL-OPCLASS = LC_ACC.
          ENDIF.
        CATCH /DBE/CX_ORD_INVALID_ITEM_CAT .
          MESSAGE E373(/DBE/COMMON) WITH CS_ITEM_DETAIL-ITCAT INTO LV_DUMMY.
          MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                  WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDTRY.

    ENDIF.
  ENDMETHOD.


  METHOD SET_XENTRY_DATA_FOR_ORDER.

    DATA: ITEM TYPE /DBE/S_POS,
          JOB  TYPE /DBE/JOB_COM.
*          ,
*          JOB2SMP TYPE /DBE/JOB_COM.

*   HEADER
    MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_VBAK_COM
                                          CHGND             = 'U'
                                          SLCTD             = 'X'

                                          ZZ_JOB_IDENTIFIER = CREATE_RESPONSE_SUCCESS-JOB-IDENTIFIER
                                          ZZ_JOB_ETAG       = EXTRACT_ETAG( CREATE_RESPONSE_SUCCESS-JOB-ETAG )
                                          ZZ_JOB_ORIGIN     = CREATE_RESPONSE_SUCCESS-JOB-INITIATOR
                                        ).
    MO_ORDER->HEADER_CHANGE( ).
*    CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).

    " ADD SERVICE MEASURE TO THE NEWLY CREATED ORDER IF IT EXISTS
    LOOP AT CREATE_RESPONSE_SUCCESS-JOB-SERVICEMEASURES INTO DATA(SM).

      " IN THIS CASE, SM AND ALL IT'S ITEMS (PARTS/OPERATIONS) ARE NEW ADDITIONS TO THE VSS ORDER
      JOB = PREPARE_JOB_FROM_SM( SM = SM ).
      APPEND JOB TO MO_ORDER->MT_JOB_DETAIL.

      " Inserted Job at the moment of sync was changed, update corresponding XJS CC
      MO_XJS_SM->UPDATE_SERVICE_MEASURE(
        EXPORTING
          COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
          SERVER           = MS_SYSTEM_MAP-SERVER
          IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
          REQUEST_BODY     = ZCL_XJS_SERVICE_MEASURES=>UPDATE_JOB2SM( JOB = JOB )
        IMPORTING
          RESPONSE_SUCCESS = DATA(UPDT_SM_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(UPDT_SM_RESPONSE_ERROR)
      ).
      IF UPDT_SM_RESPONSE_SUCCESS IS NOT INITIAL.
        REFRESH MO_ORDER->MT_JOB_DETAIL.
        APPEND VALUE #( BASE JOB

                        CHGND               = 'U'
                        SLCTD               = 'X'
                        SLCTD_EXT           = 'X'

                        ZZ_CC_IDENTIFIER    = UPDT_SM_RESPONSE_SUCCESS-IDENTIFIER
                        ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_SM_RESPONSE_SUCCESS-ETAG )
                        ZZ_SM_STATE         = UPDT_SM_RESPONSE_SUCCESS-STATE

        ) TO MO_ORDER->MT_JOB_DETAIL.
        MO_ORDER->JOB_CHANGE( ).
      ELSE.
        " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
        ROLLBACK( ERROR_RESPONSE = UPDT_SM_RESPONSE_ERROR ).
      ENDIF.

      " NEW OPERATION
      LOOP AT SM-OPERATIONS INTO DATA(SM_OPERATION).
        CLEAR ITEM.
        " PREPARE NEW ITEM
        ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                             CC_IDENTIFIER = SM-IDENTIFIER
                             OPERATION     = SM_OPERATION ).
        APPEND VALUE #( BASE ITEM
                        CHGND  = 'I' ) TO MO_ORDER->MT_ITEM_DETAIL.

        MO_XJS_OPERATION->UPDATE_OPERATION(
          EXPORTING
            COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
            SERVER           = MS_SYSTEM_MAP-SERVER
            IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
            REQUEST_BODY     = ZCL_XJS_OPERATIONS=>UPDATE_ITEM2OPERATION( ITEM = CORRESPONDING #( ITEM ) )
          IMPORTING
            RESPONSE_SUCCESS = DATA(UPDT_OPER_RESPONSE_SUCCESS)
            RESPONSE_ERROR   = DATA(UPDT_OPER_RESPONSE_ERROR)
        ).
        IF UPDT_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
          " UPDATE ITEM WITH XENTRY DETAILS
          REFRESH MO_ORDER->MT_ITEM_DETAIL.
          APPEND VALUE #( BASE ITEM

                          CHGND              = 'U'
                          SLCTD              = 'X'
                          SLCTD_EXT          = 'X'

                          ZZ_ITEM_ETAG       = EXTRACT_ETAG( UPDT_OPER_RESPONSE_SUCCESS-ETAG )
                          ZZ_ITEM_ORIGIN     = UPDT_OPER_RESPONSE_SUCCESS-ORIGIN
                          ZZ_ITEM_DMS_ORIGIN = UPDT_OPER_RESPONSE_SUCCESS-DMSORIGIN
          ) TO MO_ORDER->MT_ITEM_DETAIL.
          MO_ORDER->ITEM_CHANGE( ).
        ELSE.
        ENDIF.
      ENDLOOP.

      " NEW PART
      LOOP AT SM-PARTS INTO DATA(SM_PART).
        CLEAR ITEM.
        " PREPARE NEW ITEM
        ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                             CC_IDENTIFIER = SM-IDENTIFIER
                             PART          = SM_PART ).
        APPEND VALUE #( BASE ITEM
                        CHGND  = 'I' ) TO MO_ORDER->MT_ITEM_DETAIL.
        MO_XJS_PART->UPDATE_PARTS(
          EXPORTING
            COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
            SERVER           = MS_SYSTEM_MAP-SERVER
            IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
            REQUEST_BODY     = ZCL_XJS_PARTS=>UPDATE_ITEM2PART( ITEM = CORRESPONDING #( ITEM ) )
          IMPORTING
            RESPONSE_SUCCESS = DATA(UPDT_PART_RESPONSE_SUCCESS)
            RESPONSE_ERROR   = DATA(UPDT_PART_RESPONSE_ERROR)
        ).
        IF UPDT_PART_RESPONSE_SUCCESS IS NOT INITIAL.
          " UPDATE ITEM WITH XENTRY DETAILS
          REFRESH MO_ORDER->MT_ITEM_DETAIL.
          APPEND VALUE #( BASE ITEM

                          CHGND              = 'U'
                          SLCTD              = 'X'
                          SLCTD_EXT          = 'X'

                          ZZ_ITEM_ETAG       = EXTRACT_ETAG( UPDT_PART_RESPONSE_SUCCESS-ETAG )
                          ZZ_ITEM_ORIGIN     = UPDT_PART_RESPONSE_SUCCESS-ORIGIN
                          ZZ_ITEM_DMS_ORIGIN = UPDT_PART_RESPONSE_SUCCESS-DMSORIGIN
          ) TO MO_ORDER->MT_ITEM_DETAIL.
          MO_ORDER->ITEM_CHANGE( ).
        ELSE.
        ENDIF.
      ENDLOOP.

    ENDLOOP.

*   JOBS
    LOOP AT MO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000'.

      IF LINE_EXISTS( CREATE_RESPONSE_SUCCESS-JOB-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
        DATA(CC) = CREATE_RESPONSE_SUCCESS-JOB-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].
        JOB = VALUE #( BASE JOB
                       CHGND               = 'U'
                       SLCTD               = 'X'
                       SLCTD_EXT           = 'X'

                       ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                       ZZ_CC_ETAG          = EXTRACT_ETAG( CC-ETAG )
                       ZZ_CC_TYPE          = COND #( WHEN CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                     WHEN CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                     WHEN CC-TYPE = 'COMPLAINT'        THEN '3'
                                                     WHEN CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                    )
                       ZZ_CC_ORIGIN        = CC-ORIGIN
                       ZZ_SM_SELECTED      = ''
                     ).
        APPEND JOB TO MO_ORDER->MT_JOB_DETAIL.
        MO_ORDER->JOB_CHANGE( ).

*       ITEMS
        LOOP AT CC-OPERATIONS INTO DATA(CC_OPERATION).
          IF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_OPERATION-DMSEXTERNALID ] ).
            DATA(ITEM_O) = MO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_OPERATION-DMSEXTERNALID ].

            ITEM_O = VALUE #( BASE ITEM_O
                              CHGND               = 'U'
                              SLCTD               = 'X'
                              SLCTD_EXT           = 'X'

                              ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                              ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                              ZZ_ITEM_ETAG        = EXTRACT_ETAG( CC_OPERATION-ETAG )
                              ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                              ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN
            ).

            APPEND ITEM_O TO MO_ORDER->MT_ITEM_DETAIL.
            MO_ORDER->ITEM_CHANGE( ).
          ENDIF.
        ENDLOOP.

        LOOP AT CC-PARTS INTO DATA(CC_PART).
          IF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_PART-DMSEXTERNALID ] ).
            DATA(ITEM_P) = MO_ORDER->MT_VBAP_COM[ JOBS = CC-DMSEXTERNALID POSNR = CC_PART-DMSEXTERNALID ].

            ITEM_P = VALUE #( BASE ITEM_P
                              CHGND               = 'U'
                              SLCTD               = 'X'
                              SLCTD_EXT           = 'X'

                              ZZ_CC_IDENTIFIER    = CC-IDENTIFIER
                              ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                              ZZ_ITEM_ETAG        = EXTRACT_ETAG( CC_PART-ETAG )
                              ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                              ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                              ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL = 'X' THEN 'X' ELSE '' )
            ).

            APPEND ITEM_P TO MO_ORDER->MT_ITEM_DETAIL.
            MO_ORDER->ITEM_CHANGE( ).
          ENDIF.
        ENDLOOP.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.


  METHOD SYNC_FROM_ORD_GET.
*& ---------------------------------------------------------------------------------------- *
    REFRESH: MT_JOB_DETAIL_INS,  MT_JOB_DETAIL_UPD,  MT_JOB_DETAIL_DEL,
             MT_ITEM_DETAIL_INS, MT_ITEM_DETAIL_UPD, MT_ITEM_DETAIL_DEL.

    " ONLY JOBS HAVE CORRESPONDING TASKS, SO DELETE OTHERWISE
    LOOP AT MO_ORDER->MT_TASK_COM INTO DATA(TASK) WHERE REF_JOB = SPACE.
      MO_ORDER->SET_EXT_SLCTD(
        IV_INDEX   = SY-TABIX
        IV_TABNAME = 'MT_TASK_COM'
      ).
      APPEND VALUE #( BASE TASK
                      CHGND     = 'D'
                      SLCTD     = 'X'
                      SLCTD_EXT = 'X'
      ) TO MO_ORDER->MT_TASK_DETAIL.
    ENDLOOP.
    IF SY-SUBRC = 0.
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_TASK_DELETE ).
    ENDIF.

    "  PAIR WITH THIS IDENTIFIER
    IDENTIFIER = MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER.
*& ---------------------------------------------------------------------------------------- *
    IF IDENTIFIER IS INITIAL.
      MESSAGE 'No Identifier was selected, Sync with Xentry Portal Aborted' TYPE 'W'.
      RETURN.
    ENDIF.
*& ---------------------------------------------------------------------------------------- *
    MO_XJS_JOB->GET_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
        SERVER           = MS_SYSTEM_MAP-SERVER
        IDENTIFIER       = IDENTIFIER
      IMPORTING
        RESPONSE_SUCCESS = GETBYID_RESPONSE_SUCCESS
        RESPONSE_ERROR   = GETBYID_RESPONSE_ERROR
    ).
    IF GETBYID_RESPONSE_SUCCESS IS NOT INITIAL.
      SYNC_ORDER_HEADER( ).
      SYNC_ORDER_SM( ).
      SYNC_ORDER_CC( ).
    ENDIF.
*& ---------------------------------------------------------------------------------------- *
    MO_ORDER->MS_DIALOG_CONTROL-OK_CODE     = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
    MO_ORDER->MS_ORD_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
*& ---------------------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD CALL_ORDER_ENGINE.
*& ------------------------------------------------------------------- *
    DATA:
      LV_NO_CLONE        LIKE MO_ORDER->MS_DIALOG_CONTROL-NO_CLONE,
      LV_RECURSION_DEPTH LIKE MO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH,
      LV_DIALOG          LIKE MO_ORDER->MS_DIALOG_CONTROL-DIALOG,
      LS_BAPIRET         TYPE BAPIRET2,
      LT_BAPIRET         TYPE BAPIRET2_T,
      LV_ERROR           TYPE ABAP_BOOL.

    MO_LOG->CLEAR( ).
*& ------------------------------------------------------------------- *
* Remember old values
*& ------------------------------------------------------------------- *
    LV_RECURSION_DEPTH        = MO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH.
    LV_NO_CLONE               = MO_ORDER->MS_DIALOG_CONTROL-NO_CLONE.
    LV_DIALOG                 = MO_ORDER->MS_DIALOG_CONTROL-DIALOG.

    DATA(LV_NO_COMMIT)        = MO_ORDER->MS_OE_CONTROL-NO_COMMIT.
    DATA(LV_DIALOG_NO_COMMIT) = MO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT.
*& ------------------------------------------------------------------- *
* Set the action specific settings
*& ------------------------------------------------------------------- *
    IF IV_EVENT = /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW.
      MO_ORDER->MS_DIALOG_CONTROL-NO_CLONE = ABAP_TRUE.
    ENDIF.
    MO_ORDER->MS_DIALOG_CONTROL-DIALOG     = ABAP_FALSE.
    MO_ORDER->MS_OE_CONTROL-NO_COMMIT      = IV_NO_COMMIT.
    MO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT  = IV_NO_COMMIT.
*& ------------------------------------------------------------------- *
* Call the order engine
*& ------------------------------------------------------------------- *
*    MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET[] ).
    MO_ORDER->BAL_TMP_REFRESH( ).

    CALL FUNCTION '/DBE/OE_MAIN_CONTROL'
      EXPORTING
        IV_EVENT         = IV_EVENT
        IO_ORDER         = MO_ORDER
      EXCEPTIONS
        INTERNAL_ERROR   = 1
        NOTHING_SELECTED = 2
        ACTION_ERROR     = 3
        OTHERS           = 4.
    IF SY-SUBRC <> 0.
      LV_ERROR = ABAP_TRUE.
    ENDIF.

    LT_BAPIRET[] = MO_ORDER->BAL_EXPORT( ).
    IF LS_BAPIRET-ID IS NOT INITIAL.
      INSERT LS_BAPIRET INTO LT_BAPIRET[] INDEX 1.
    ENDIF.
*& ------------------------------------------------------------------- *
* Set back the previous values
* set back the recursion depth. Unfortunatelly /DBE/ORD_INT_ORDER_ENGINE_CALL resets it
*& ------------------------------------------------------------------- *
    MO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH = LV_RECURSION_DEPTH.
    MO_ORDER->MS_DIALOG_CONTROL-NO_CLONE    = LV_NO_CLONE.
    MO_ORDER->MS_DIALOG_CONTROL-DIALOG      = LV_DIALOG.

    MO_ORDER->MS_OE_CONTROL-NO_COMMIT       = LV_NO_COMMIT.
    MO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT   = LV_DIALOG_NO_COMMIT.
*& ------------------------------------------------------------------- *
* Do the clean up
* in some scenarios the positions remail in the Item Detail (e.g. using Rejected Jobs).
* This blocks the further usage of the order
*& ------------------------------------------------------------------- *
    CLEAR: MO_ORDER->MT_ITEM_DETAIL[],
           MO_ORDER->MT_JOB_DETAIL[],
           MO_ORDER->MT_TASK_DETAIL[].
    MO_ORDER->BAL_TMP_REFRESH( ).
*& ------------------------------------------------------------------- *
* Raise the exception if the error occured
*& ------------------------------------------------------------------- *
    MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET[] ).

    IF LV_ERROR = ABAP_TRUE AND LT_BAPIRET IS NOT INITIAL.
      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.
    ENDIF.
*& ------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD DISPLAY_DETAIL_BALLOG.

    IF MO_ORDER IS BOUND.

      IF SY-UNAME = 'AHMED.NASR'.
        BREAK-POINT.
      ENDIF.

*     Serialize the JSON string into the matching deep datatype
      /UI2/CL_JSON=>SERIALIZE(
        EXPORTING
          DATA             = IV_DATA                                      " Data to serialize
          PRETTY_NAME      = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE         " Pretty Print property names
          COMPRESS         = ABAP_TRUE                                    " Skip empty elements
          ASSOC_ARRAYS     = ABAP_TRUE                                    " Serialize tables with unique keys as associative array
          ASSOC_ARRAYS_OPT = ABAP_TRUE                                    " Optimize rendering of name-value maps
        RECEIVING
          R_JSON           = DATA(R_JSON)                                 " JSON string
      ).

      DATA: LT_LINES TYPE STANDARD TABLE OF STRING WITH EMPTY KEY,
            LV_POS   TYPE I,
            LV_IDX   TYPE I VALUE 1,
            T_PAR    TYPE BAL_T_PAR.

      WHILE LV_POS < STRLEN( R_JSON ).
        APPEND |{ LV_IDX }: { R_JSON+LV_POS(75) }| TO T_PAR.
        APPEND VALUE #( PARNAME  = LV_IDX
                        PARVALUE = |{ R_JSON+LV_POS(75) }|
        ) TO T_PAR.

        LV_POS += 75.
        LV_IDX += 1.
      ENDWHILE.

      MO_ORDER->MO_BAL->ADD_MESSAGE(
        EXPORTING
          IS_MSG           = VALUE #(
                                      DETLEVEL  = '1'
                                      PROBCLASS = '1'
                                      PARAMS    = VALUE #(
                                                           T_PAR     = T_PAR
                                                           CALLBACK  = VALUE #(
                                                                                USEREXITP = ''
                                                                                USEREXITF = 'ZXJS_DISPLAY_LOG'
                                                                                USEREXITT = 'F'
                                                           )
*                                                                       ALTEXT    =
                                                         )
          )                 " Application Log: Message Data
        EXCEPTIONS
          EX_MSG_NOT_ADDED = 1                " Message not added
          OTHERS           = 2
      ).
      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
          WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

    ENDIF.
  ENDMETHOD.


  METHOD EXTRACT_LTEXT.

    IF MO_ORDER IS BOUND.
      DATA: LV_DUMMY  TYPE C,
            LV_TDNAME TYPE TDOBNAME.
      FIELD-SYMBOLS: <JOB>  TYPE /DBE/JOB_COM,
                     <TASK> TYPE /DBE/TASK_COM.

*--> Get the instance of /DBE/cl_ord_text. Here are kept all texts
*    instances
      IF MO_CL_ORD_TEXT IS NOT BOUND.
        MO_CL_ORD_TEXT ?= MO_ORDER->OBJECT_GET(
          IV_CLASSNAME = /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME
          IV_KEY       = /DBE/CL_ORD_TEXT=>CV_OBJECT_KEY
        ).
        IF MO_CL_ORD_TEXT IS NOT BOUND.
          MESSAGE E030(/DBE/OE) WITH /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME INTO LV_DUMMY.
          MO_ORDER->BAL_ADD_SYMESSAGE( ).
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
  ENDMETHOD.


  METHOD PREPARE_ITEM_DETAIL.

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
    LO_ORD_CUSTOMIZING ?= MO_ORDER->OBJECT_GET(
      IV_CLASSNAME = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME
      IV_KEY       = /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_KEY ).
    IF LO_ORD_CUSTOMIZING IS NOT BOUND.
      MESSAGE X030(/DBE/OE) WITH /DBE/CL_ORD_CUSTOMIZING=>CV_OBJECT_NAME.
    ENDIF.

*--> clear selected flag
    CALL METHOD MO_ORDER->RESET_EXT_SLCTD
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
      MOVE-CORRESPONDING MO_ORDER->MS_VBAK_COM TO CS_ITEM_DETAIL.
      CLEAR CS_ITEM_DETAIL-NETWR.
      CLEAR CS_ITEM_DETAIL-VGUID.                           "N.2254274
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
*      CS_ITEM_DETAIL-POSNR = MO_ORDER->GET_NEXT_POSNR( ).

      DATA:
        LV_INDEX    TYPE SYTABIX,
        LV_POSNR_DB LIKE CS_ITEM_DETAIL-POSNR.
      FIELD-SYMBOLS:
        <ITEM_DETAIL> LIKE LINE OF MO_ORDER->MT_ITEM_DETAIL,
        <VBAP_COM>    LIKE LINE OF MO_ORDER->MT_VBAP_COM,
        <VBAP_DB>     LIKE LINE OF MO_ORDER->MT_VBAP_DB.

      CLEAR CS_ITEM_DETAIL-POSNR.

      "get next item no. from COM
      LV_INDEX = LINES( MO_ORDER->MT_VBAP_COM ).
      IF LV_INDEX > 0.
        READ TABLE MO_ORDER->MT_VBAP_COM ASSIGNING <VBAP_COM> INDEX LV_INDEX.
        IF SY-SUBRC <> 0.
          MESSAGE X016(/DBE/ORDER) WITH 'GET_NEXT_POSNR' '' '' ''.
        ENDIF.
        CS_ITEM_DETAIL-POSNR = <VBAP_COM>-POSNR.
      ELSE.
        CS_ITEM_DETAIL-POSNR = '000000'.
      ENDIF.

      "get next item no. from DB
      DATA(LT_VBAP_DB) = CORRESPONDING /DBE/VBAP_COM_TT( MO_ORDER->MT_VBAP_DB ).
      DELETE LT_VBAP_DB WHERE CHGND = 'D'.
      SORT LT_VBAP_DB ASCENDING BY POSNR.

      LV_INDEX = LINES( LT_VBAP_DB ).
*      LV_INDEX = LINES( MO_ORDER->MT_VBAP_DB ).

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
      LV_INDEX = LINES( MO_ORDER->MT_ITEM_DETAIL ).
      IF LV_INDEX > 0.
        READ TABLE MO_ORDER->MT_ITEM_DETAIL ASSIGNING <ITEM_DETAIL> INDEX LV_INDEX.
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
          IV_AUFART               = MO_ORDER->MS_VBAK_COM-AUFART
          IS_VBAK                 = MO_ORDER->MS_VBAK_COM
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
          IV_AUFART               = MO_ORDER->MS_VBAK_COM-AUFART
          IS_VBAK                 = MO_ORDER->MS_VBAK_COM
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

    IF MO_ORDER->MS_VBAK_COM-ENGINE = 'FO'.
      "fill job number in case of fleet vehicle and model
      READ TABLE MO_ORDER->MT_VBAP_COM TRANSPORTING NO FIELDS WITH KEY POSNR = CS_ITEM_DETAIL-POSNR.
      IF SY-SUBRC <> 0.
        "it's a new item
        TRY.
            IF LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_VEHICLE( CS_ITEM_DETAIL-ITCAT ) = ABAP_TRUE OR
               LO_ORD_CUSTOMIZING->MO_ORD_ITCAT->IS_MODEL( CS_ITEM_DETAIL-ITCAT )   = ABAP_TRUE.
              IF CS_ITEM_DETAIL-JOBS IS INITIAL OR
                 CS_ITEM_DETAIL-JOBS = '0'      OR
                 CS_ITEM_DETAIL-JOBS = '000000'.
                CS_ITEM_DETAIL-JOBS = MO_ORDER->GET_NEXT_JOBNR( ).
              ELSE.
                READ TABLE MO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
                IF SY-SUBRC <> 0.
                  CS_ITEM_DETAIL-JOBS = MO_ORDER->GET_NEXT_JOBNR( ).
                ENDIF.
              ENDIF.
            ELSE.
              IF NOT ( CS_ITEM_DETAIL-JOBS IS INITIAL OR
                       CS_ITEM_DETAIL-JOBS = '0'      OR
                       CS_ITEM_DETAIL-JOBS = '000000').
                "check if job exist otherwise delete
                READ TABLE MO_ORDER->MT_JOB_COM TRANSPORTING NO FIELDS WITH KEY JOBNR = CS_ITEM_DETAIL-JOBS.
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
    LO_ORD_PRICING ?= MO_ORDER->OBJECT_GET(
      IV_CLASSNAME = /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME
      IV_KEY       = /DBE/CL_ORD_PRICING=>CV_OBJECT_KEY
    ).
    IF LO_ORD_PRICING IS NOT BOUND.
      MESSAGE A030(/DBE/OE) WITH /DBE/CL_ORD_PRICING=>CV_OBJECT_NAME.
    ENDIF.

    LT_INSTANCE_PRICING  = LO_ORD_PRICING->INSTANCE_GET_ALL( ).

    MOVE-CORRESPONDING CS_ITEM_DETAIL TO LS_VBAP.
    LS_VBAK = MO_ORDER->MS_VBAK_COM.

    CALL FUNCTION '/DBE/MAP_KOMV_TO_COND_FIELDS'
      EXPORTING
        IT_INSTANCE_PRICING = LT_INSTANCE_PRICING
      CHANGING
        CS_VBAK             = LS_VBAK
        CS_VBAP             = LS_VBAP.

    CS_ITEM_DETAIL = LS_VBAP.

  ENDMETHOD.


  METHOD REFRESH_MATERIAL_DATA.

    DATA:
      LS_MTCOM         TYPE MTCOM,
      LS_MTCOR         TYPE MTCOR,
      LS_T001W         TYPE T001W,
      LS_MAEPV         TYPE MAEPV,
      LS_MARD          TYPE MARD,
      LS_RETURN        TYPE MTCOR,
      LV_DUMMY         TYPE C,

      LS_PREV_MATERIAL TYPE /DBE/S_POS,
      CS_ITEM_DETAIL_2 TYPE /DBE/S_POS.

*--> check availability
    IF NOT CS_ITEM_DETAIL-MATNR18 IS INITIAL.
      IF CS_ITEM_DETAIL-EDATU IS INITIAL.
*         Delivery Date EDATU
        MOVE-CORRESPONDING CS_ITEM_DETAIL TO CS_ITEM_DETAIL_2.
        CALL FUNCTION '/DBE/ORD_INT_DELIVERY_DATE'
          EXPORTING
            IS_VBAK_COM    = MO_ORDER->MS_VBAK_COM
            IS_ITEM_DETAIL = CS_ITEM_DETAIL_2
          IMPORTING
            EV_EDATU       = CS_ITEM_DETAIL-EDATU.
      ENDIF.

      CALL FUNCTION '/DBE/CO_ORD_MAT_AVAIL'
        EXPORTING
          IO_ORDER   = MO_ORDER
          I_MATNR    = CS_ITEM_DETAIL-MATNR18
          I_EDATU    = CS_ITEM_DETAIL-EDATU
          I_MEINS    = CS_ITEM_DETAIL-MEINS
          I_WERKS    = CS_ITEM_DETAIL-WERKS
          I_LGORT    = CS_ITEM_DETAIL-LGORT
          I_ATP_LOCK = ABAP_TRUE
        IMPORTING
          E_LABST_W  = CS_ITEM_DETAIL-LABST_WERKS
          E_LABST_L  = CS_ITEM_DETAIL-LABST_LGORT
          E_VRFMG_W  = CS_ITEM_DETAIL-VRFMG_WERKS
          E_VRFMG_L  = CS_ITEM_DETAIL-VRFMG_LGORT
        EXCEPTIONS
          NOT_FOUND  = 1.
      IF SY-SUBRC <> 0.
        MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
                WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
      ENDIF.

      LS_MTCOM-KENNG = 'MARD'.
      LS_MTCOM-MATNR = CS_ITEM_DETAIL-MATNR18.
      LS_MTCOM-WERKS = MO_ORDER->MS_VBAK_COM-WERKS.
      LS_MTCOM-NOVOR = ABAP_TRUE.
      LS_MTCOM-LGORT = CS_ITEM_DETAIL-LGORT.
      LS_MTCOM-MAXTZ = 100.

*       Storage Bin is no more updated after saving order            N:1604392
      IF CS_ITEM_DETAIL-TAXKM IS INITIAL.
        CLEAR LS_MTCOM.
        CALL FUNCTION 'T001W_READ'
          EXPORTING
            WERKS    = MO_ORDER->MS_VBAK_COM-WERKS
          IMPORTING
            STRUCT   = LS_T001W
          EXCEPTIONS
            NO_ENTRY = 1
            OTHERS   = 2.
        IF SY-SUBRC = 0.
          LS_MTCOM-KENNG = 'MAEPV'.
          LS_MTCOM-MATNR = CS_ITEM_DETAIL-MATNR18.
          LS_MTCOM-WERKS = MO_ORDER->MS_VBAK_COM-WERKS.
          LS_MTCOM-VKORG = MO_ORDER->MS_VBAK_COM-VKORG.
          LS_MTCOM-VTWEG = MO_ORDER->MS_VBAK_COM-VTWEG.
          LS_MTCOM-ALAND = LS_T001W-LAND1.

          CALL FUNCTION 'MATERIAL_READ'
            EXPORTING
              SCHLUESSEL = LS_MTCOM
            IMPORTING
              MATDATEN   = LS_MAEPV
              RETURN     = LS_RETURN
            EXCEPTIONS
              OTHERS     = 25.
          CS_ITEM_DETAIL-TAXKM = LS_MAEPV-TAXM1.
        ENDIF.
      ENDIF.
    ENDIF.

  ENDMETHOD.


  METHOD UPDATE_ORDER_HEADER.

*     Header Level Changes
    IF MO_ORDER->MS_VBAK_COM-VHVIN <> GETBYID_RESPONSE_SUCCESS-FINORVIN           OR
       MO_ORDER->MS_VBAK_COM-LICPL <> GETBYID_RESPONSE_SUCCESS-LICENSEPLATENUMBER OR
       MO_ORDER->MS_VBAK_COM-WAERK <> GETBYID_RESPONSE_SUCCESS-CURRENCY.
      MO_XJS_JOB->UPDATE_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = ME->MS_SYSTEM_MAP-BUKRS
          SERVER           = ME->MS_SYSTEM_MAP-SERVER
          IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )
          REQUEST_BODY     = VALUE #(
                                      AUTOMATIC_TRANSFER        = 'false'
*                                      CERTIFIED_SERVICE_ADVISOR = ''
*                                      CERTIFIED_TECHNICIAN      = ''
                                      CURRENCY                  = MO_ORDER->MS_VBAK_COM-WAERK
*                                      DISTANCE_UNIT             = ''
                                      FIN_OR_VIN                = MO_ORDER->MS_VBAK_COM-VHVIN
                                      GROSS_NET_INDICATOR       = 'GROSS'
*                                      JOB_DMS_ID                = ''     " DO NOT USE: LEGACY DMS ID
*                                      JOB_TYPE                  = ''
                                      LICENSE_PLATE_NUMBER      = MO_ORDER->MS_VBAK_COM-LICPL
                                      ME_CONNECT_STATE          = 'NONE'
*                                      OFFER_PRICE_LOCKED        = ''
*                                      STATE                     = ''
          )
        IMPORTING
          RESPONSE_SUCCESS = DATA(UPDATE_HDR_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(UPDATE_HDR_RESPONSE_ERROR)
      ).
      IF UPDATE_HDR_RESPONSE_SUCCESS IS NOT INITIAL.
        CLEAR MO_ORDER->MS_HEADER_DETAIL.
        MO_ORDER->MS_HEADER_DETAIL = MO_ORDER->MS_VBAK_COM.
        MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_HEADER_DETAIL
                                              CHGND       = 'U'
                                              SLCTD       = 'X'
                                              ZZ_JOB_ETAG = EXTRACT_ETAG( UPDATE_HDR_RESPONSE_SUCCESS-ETAG )
        ).
*        MO_ORDER->HEADER_CHANGE( ).
        CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).
      ENDIF.
    ENDIF.

    IF MO_ORDER->MS_VBAK_COM-MILEAGE     <> GETBYID_RESPONSE_SUCCESS-BASICANDMAINTENANCEDATA-ODOMETER-VALUE OR
       MO_ORDER->MS_VBAK_COM-MILEAGE_UOM <> GETBYID_RESPONSE_SUCCESS-BASICANDMAINTENANCEDATA-ODOMETER-UNIT  OR
       MO_ORDER->MS_VBAK_COM-HSTAT       <> MO_ORDER->MS_VBAK_DB-HSTAT.
      MO_XJS_JOB->BASICANDMAINT_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = ME->MS_SYSTEM_MAP-BUKRS
          SERVER           = ME->MS_SYSTEM_MAP-SERVER
          IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )
          REQUEST_BODY     = MO_XJS_JOB->GET_VSS_ORDER_BAM( ORDER_NUMBER = MO_ORDER->MS_VBAK_COM-VBELN ORDER = MO_ORDER )
        IMPORTING
          RESPONSE_SUCCESS = DATA(BAM_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(BAM_RESPONSE_ERROR)
      ).
      IF BAM_RESPONSE_SUCCESS IS NOT INITIAL.
        CLEAR MO_ORDER->MS_HEADER_DETAIL.
        MO_ORDER->MS_HEADER_DETAIL = MO_ORDER->MS_VBAK_COM.
        MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_HEADER_DETAIL
                                              CHGND       = 'U'
                                              SLCTD       = 'X'
                                              ZZ_JOB_ETAG = EXTRACT_ETAG( BAM_RESPONSE_SUCCESS-ETAG )
        ).
        CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).
      ENDIF.
    ENDIF.

    IF |{ MO_ORDER->MS_VBAK_COM-PARTNER ALPHA = OUT }| <> GETBYID_RESPONSE_SUCCESS-CUSTOMER-NUMBER.
      MO_XJS_JOB->CUSTOMER_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = ME->MS_SYSTEM_MAP-BUKRS
          SERVER           = ME->MS_SYSTEM_MAP-SERVER
          IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )
          REQUEST_BODY     = MO_XJS_JOB->GET_VSS_ORDER_CUSTOMER_INFO( CUSTOMER_NUMBER = MO_ORDER->MS_VBAK_COM-PARTNER ORDER = MO_ORDER )
        IMPORTING
          RESPONSE_SUCCESS = DATA(CUSTOMER_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(CUSTOMER_RESPONSE_ERROR)
      ).
      IF CUSTOMER_RESPONSE_SUCCESS IS NOT INITIAL.
        CLEAR MO_ORDER->MS_HEADER_DETAIL.
        MO_ORDER->MS_HEADER_DETAIL = MO_ORDER->MS_VBAK_COM.
        MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_HEADER_DETAIL
                                              CHGND       = 'U'
                                              SLCTD       = 'X'
                                              ZZ_JOB_ETAG = EXTRACT_ETAG( CUSTOMER_RESPONSE_SUCCESS-ETAG )
        ).
        CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).
      ENDIF.
    ENDIF.

    IF MO_ORDER->MS_VBAK_COM-VISIT_START_DATE <> MO_ORDER->MS_VBAK_DB-VISIT_START_DATE OR
       MO_ORDER->MS_VBAK_COM-VISIT_START_DATE  = '00000000'                            OR
       MO_ORDER->MS_VBAK_COM-VISIT_END_DATE   <> MO_ORDER->MS_VBAK_DB-VISIT_END_DATE   OR
       MO_ORDER->MS_VBAK_COM-VISIT_END_DATE    = '00000000'                            OR
       MO_ORDER->MS_VBAK_COM-PRICE_LIMIT      <> MO_ORDER->MS_VBAK_DB-PRICE_LIMIT.

      MO_XJS_JOB->ORDER_V2_JOB_BY_ID(
        EXPORTING
          COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
          SERVER           = MS_SYSTEM_MAP-SERVER
          IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )
          REQUEST_BODY     = ZCL_XJS_JOB=>GET_VSS_ORDER_HEADER( ORDER_NUMBER = MO_ORDER->MS_VBAK_COM-VBELN ORDER = MO_ORDER )
        IMPORTING
          RESPONSE_SUCCESS = DATA(ORDER_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(ORDER_RESPONSE_ERROR)
      ).
      IF ORDER_RESPONSE_SUCCESS IS NOT INITIAL.
        CLEAR MO_ORDER->MS_HEADER_DETAIL.
        MO_ORDER->MS_HEADER_DETAIL = MO_ORDER->MS_VBAK_COM.
        MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_HEADER_DETAIL
                                              CHGND       = 'U'
                                              SLCTD       = 'X'
                                              ZZ_JOB_ETAG = EXTRACT_ETAG( ORDER_RESPONSE_SUCCESS-ETAG )
        ).
        CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).
      ENDIF.
    ENDIF.

  ENDMETHOD.


  METHOD UPDATE_ORDER_ITEMS.

    DATA: JOB              TYPE /DBE/JOB_COM,
          ITEM             TYPE /DBE/S_POS,
*          ITEM             TYPE /DBE/VBAP_COM,
          ITEM_MOVED       TYPE XFELD VALUE ABAP_FALSE,
          LR_ITEMS_IGNORED TYPE RANGE OF /DBE/POSNR.

    SELECT
      FROM MARA
    FIELDS MATNR, ZZPART_NUMBER
       FOR ALL ENTRIES IN @MO_ORDER->MT_VBAP_COM
     WHERE MATNR = @MO_ORDER->MT_VBAP_COM-MATNR18
       AND ZZPART_NUMBER IS NOT INITIAL
      INTO TABLE @DATA(LT_MATERIALS).

    LOOP AT MO_ORDER->MT_VBAP_COM INTO ITEM.
      CASE ITEM-CHGND.
        WHEN ' '.  " NO CHANGE
          " START COMPARING ETAGS AND PULL UPDATES IF CHANGES WERE DETECTED
          IF IS_RFC_CALL = ABAP_FALSE.
            IF LINE_EXISTS( MT_JOB_COM[ JOBNR = ITEM-JOBS ] ).
              JOB = MT_JOB_COM[ JOBNR = ITEM-JOBS ].
            ELSE.
              JOB = MO_ORDER->MT_JOB_COM[ JOBNR = ITEM-JOBS ].
            ENDIF.
          ELSEIF IS_RFC_CALL = ABAP_TRUE AND SY-SUBRC <> 0.
            JOB = MO_ORDER->MT_JOB_COM[ JOBNR = ITEM-JOBS ].
          ENDIF.

          IF LINE_EXISTS( GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
            DATA(CC) = GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].

            CASE ITEM-ITCAT.
              WHEN 'P001' OR 'P008'.
                IF LINE_EXISTS( CC-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ] ).
                  DATA(CC_OPERATION) = CC-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ].
                  IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( CC_OPERATION-ETAG ).
                    ITEM = PREPARE_ITEM(
                      IS_ITEM       = ITEM                  " Structure for Items in Order Processing
                      JOBNR         = JOB-JOBNR                 " Job Number
                      CC_IDENTIFIER = CC-IDENTIFIER
                      OPERATION     = CC_OPERATION
                    ).
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM CHGND = 'U' ) TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ENDIF.
                ENDIF.
              WHEN 'P002' OR 'P009'.
                IF LINE_EXISTS( CC-PARTS[ DMSEXTERNALID = ITEM-POSNR ] ).
                  DATA(CC_PART) = CC-PARTS[ DMSEXTERNALID = ITEM-POSNR ].
                  IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( CC_PART-ETAG ).
                    ITEM = PREPARE_ITEM(
                      IS_ITEM       = ITEM                  " Structure for Items in Order Processing
                      JOBNR         = JOB-JOBNR                 " Job Number
                      CC_IDENTIFIER = CC-IDENTIFIER
                      PART          = CC_PART
                    ).
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM CHGND = 'U' ) TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ENDIF.
                ENDIF.
            ENDCASE.


          ELSEIF LINE_EXISTS( GETBYID_RESPONSE_SUCCESS-SERVICEMEASURES[ DMSEXTERNALID = JOB-JOBNR ] ).
            DATA(SM) = GETBYID_RESPONSE_SUCCESS-SERVICEMEASURES[ DMSEXTERNALID = JOB-JOBNR ].

            CASE ITEM-ITCAT.
              WHEN 'P001' OR 'P008'.
                IF LINE_EXISTS( SM-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ] ).
                  DATA(SM_OPERATION) = SM-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ].
                  IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( SM_OPERATION-ETAG ).
                    ITEM = PREPARE_ITEM(
                      IS_ITEM       = ITEM                  " Structure for Items in Order Processing
                      JOBNR         = JOB-JOBNR                 " Job Number
                      CC_IDENTIFIER = SM-IDENTIFIER
                      OPERATION     = SM_OPERATION
                    ).
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM CHGND = 'U' ) TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ENDIF.
                ENDIF.
              WHEN 'P002' OR 'P009'.
                IF LINE_EXISTS( SM-PARTS[ DMSEXTERNALID = ITEM-POSNR ] ).
                  DATA(SM_PART) = SM-PARTS[ DMSEXTERNALID = ITEM-POSNR ].
                  IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( SM_PART-ETAG ).
                    ITEM = PREPARE_ITEM(
                      IS_ITEM       = ITEM                  " Structure for Items in Order Processing
                      JOBNR         = JOB-JOBNR                 " Job Number
                      CC_IDENTIFIER = SM-IDENTIFIER
                      PART          = SM_PART
                    ).
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM CHGND = 'U' ) TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ENDIF.
                ENDIF.
            ENDCASE.

          ENDIF.

        WHEN 'I'.  " INSERT


          " Case Scenarios At Item Insert:
          " ----------------------------------------------
          " 1. Item is inserted as a result from sync with XJS --> Inserted Item With Full XJS Details --> Skip insert to XJS Again as to avoid duplication
          " 2. Item is inserted from SAP --> No corresponding XJS Operation/Part --> Insert into XJS Customer Concern

          " DO NOT PROCESS ITEMS PLACED ON DEFAULT JOB AND REJECTED ITEMS
          CHECK ITEM-JOBS <> '000000' AND ITEM-ITCANC = SPACE.

          IF LINE_EXISTS( MT_VBAP_COM[ POSNR = ITEM-POSNR ] ) OR ( IS_RFC_CALL = ABAP_TRUE ).
            " 1. Item is inserted as a result from sync with XJS --> Inserted Item With Full XJS Details --> Skip insert to XJS Again as to avoid duplication
            IF ITEM-ZZ_ITEM_IDENTIFIER IS NOT INITIAL.
*            IF ITEM <> MO_ORDER->MT_VBAP_COM[ POSNR = ITEM-POSNR ] AND ITEM-ZZ_ITEM_IDENTIFIER IS NOT INITIAL.

              " Inserted Item at the moment of sync was changed, update corresponding XJS Operation/Part
              CASE ITEM-ITCAT.
                WHEN 'P001' OR 'P008'.
                  MO_XJS_OPERATION->UPDATE_OPERATION(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                      SERVER           = MS_SYSTEM_MAP-SERVER
                      IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
                      REQUEST_BODY     = ZCL_XJS_OPERATIONS=>UPDATE_ITEM2OPERATION( ITEM = CORRESPONDING #( ITEM ) )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(UPDT_OPER_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(UPDT_OPER_RESPONSE_ERROR)
                  ).
                  IF UPDT_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
                    " UPDATE ITEM WITH XENTRY DETAILS
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM
                                    ZZ_ITEM_ETAG       = EXTRACT_ETAG( UPDT_OPER_RESPONSE_SUCCESS-ETAG )
                                    ZZ_ITEM_ORIGIN     = UPDT_OPER_RESPONSE_SUCCESS-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN = UPDT_OPER_RESPONSE_SUCCESS-DMSORIGIN
                    ) TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ENDIF.

                WHEN 'P002' OR 'P009'.
                  MO_XJS_PART->UPDATE_PARTS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                      SERVER           = MS_SYSTEM_MAP-SERVER
                      IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
                      REQUEST_BODY     = ZCL_XJS_PARTS=>UPDATE_ITEM2PART( ITEM = CORRESPONDING #( ITEM ) )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(UPDT_PART_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(UPDT_PART_RESPONSE_ERROR)
                  ).
                  IF UPDT_PART_RESPONSE_SUCCESS IS NOT INITIAL.
                    " UPDATE ITEM WITH XENTRY DETAILS
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM
                                    ZZ_ITEM_ETAG       = EXTRACT_ETAG( UPDT_PART_RESPONSE_SUCCESS-ETAG )
                                    ZZ_ITEM_ORIGIN     = UPDT_PART_RESPONSE_SUCCESS-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN = UPDT_PART_RESPONSE_SUCCESS-DMSORIGIN
                    ) TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ENDIF.
                WHEN OTHERS.
              ENDCASE.

              APPEND VALUE #( SIGN = 'E' OPTION = 'EQ' LOW = ITEM-POSNR ) TO LR_ITEMS_IGNORED.

            ENDIF.


          ELSE.


            " Case 2. Item is inserted from SAP --> No corresponding XJS Operation/Part --> Insert into XJS Customer Concern
            IF ITEM-JOBS IS NOT INITIAL AND ITEM-JOBS <> '000000'.

              JOB = MO_ORDER->MT_JOB_COM[ JOBNR = ITEM-JOBS ].

              CASE ITEM-ITCAT.
                WHEN 'P001' OR 'P008'.
*                LT_OPERATIONS_TMP = ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = ITEM-JOBS ORDER = MO_ORDER ).
                  MO_XJS_OPERATION->CREATE_OPERATIONS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                      SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                      REQUEST_BODY     = ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER )
                      IT_PARAMETERS    = VALUE #(
                                                  ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                      )                " table for name value pairs
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(CRTE_OPER_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(CRTE_OPER_RESPONSE_ERROR)
                  ).
                  IF CRTE_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    ITEM = VALUE #( BASE ITEM

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER   = JOB-ZZ_CC_IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-IDENTIFIER
                                    ZZ_ITEM_ETAG       = EXTRACT_ETAG( CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ETAG )
                                    ZZ_ITEM_ORIGIN     = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-DMSORIGIN
                    ).
                    APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ELSE.
                  ENDIF.
                WHEN 'P002' OR 'P009'.
*                LT_PARTS_TMP = ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = ITEM-JOBS ORDER = MO_ORDER ).
                  MO_XJS_PART->CREATE_PARTS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                      SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                      REQUEST_BODY     = ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER )
                      IT_PARAMETERS    = VALUE #(
                                                  ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                      )                " table for name value pairs
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(CRTE_PART_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(CRTE_PART_RESPONSE_ERROR)
                  ).
                  IF CRTE_PART_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    ITEM = VALUE #( BASE ITEM

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = JOB-ZZ_CC_IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-IDENTIFIER
                                    ZZ_ITEM_ETAG        = EXTRACT_ETAG( CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ETAG )
                                    ZZ_ITEM_ORIGIN      = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-DMSORIGIN
                                    ZZ_ITEM_IS_CRITICAL = COND #( WHEN CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )
                    ).

                    APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                    MO_ORDER->ITEM_CHANGE( ).
                  ELSE.
                  ENDIF.
                WHEN OTHERS.
              ENDCASE.
            ENDIF.



          ENDIF.



        WHEN 'U'.

          JOB = MO_ORDER->MT_JOB_COM[ JOBNR = ITEM-JOBS ].

          IF LINE_EXISTS( MO_ORDER->MT_JOB_DB[ JOBNR = ITEM-JOBS ] ).
            DATA(JOB_B4_UPD) = MO_ORDER->MT_JOB_DB[ JOBNR = ITEM-JOBS ].
            IF JOB-CHGND = 'U' AND JOB-REJECTED <> JOB_B4_UPD-REJECTED.
              " IN THIS CASE, SYSTEM IS UNREJECTING THE JOB AND IT'S ITEMS, THEREFORE THESE ARE FALSE ITEM UPDATES.
              CONTINUE.
            ENDIF.
          ENDIF.


          " Case Scenarios At Job Update:
          " ----------------------------------------------
          " 1. Item is rejected --> Delete Corresponding Operation/Part in XJS CC and clear XJS Operation/Part's Details from SAP Item
          " 2. Item is Unrejected --> Rebuild Operation/Part with Item Details and update ETAG back to SAP Item
          " 3. Item is moved to another job --> update corresponding Operation/Part and Update SAP Item with XJS Details
          " 4. Item is changed within normal conditions --> update corresponding Operation/Part and Update SAP Item with XJS Details

          IF ITEM-ITCANC = ABAP_TRUE.
            " Case 1. Item is rejected --> Delete Corresponding Operation/Part in XJS CC and clear XJS Operation/Part's Details from SAP Item
            CASE ITEM-ITCAT.
              WHEN 'P001' OR 'P008'.
                MO_XJS_OPERATION->DELETE_OPERATION(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                    SERVER           = MS_SYSTEM_MAP-SERVER
                    IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
                  IMPORTING
                    RESPONSE_SUCCESS = DATA(DELETE_OPER_RESPONSE_SUCCESS)
                    RESPONSE_ERROR   = DATA(DELETE_OPER_RESPONSE_ERROR)
                ).
                IF DELETE_OPER_RESPONSE_ERROR IS NOT INITIAL.
                ELSE.
*                 " CLEAR XENTRY DETAILS FROM REJECTED ITEM
                  ITEM = VALUE #( BASE ITEM

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER    = ''
                                  ZZ_ITEM_IDENTIFIER  = ''
                                  ZZ_ITEM_ETAG        = ''
                                  ZZ_ITEM_ORIGIN      = ''
                                  ZZ_ITEM_DMS_ORIGIN  = ''
                                  ZZ_ITEM_IS_CRITICAL = ''
                  ).
                  APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                  MO_ORDER->ITEM_CHANGE( ).
                ENDIF.
              WHEN 'P002' OR 'P009'.
                MO_XJS_PART->DELETE_PARTS(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                    SERVER           = MS_SYSTEM_MAP-SERVER
                    IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
                  IMPORTING
                    RESPONSE_SUCCESS = DATA(DELETE_PART_RESPONSE_SUCCESS)
                    RESPONSE_ERROR   = DATA(DELETE_PART_RESPONSE_ERROR)
                ).
                IF DELETE_PART_RESPONSE_ERROR IS NOT INITIAL.
                ELSE.
*                 " CLEAR XENTRY DETAILS FROM REJECTED ITEM
                  ITEM = VALUE #( BASE ITEM

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER    = ''
                                  ZZ_ITEM_IDENTIFIER  = ''
                                  ZZ_ITEM_ETAG        = ''
                                  ZZ_ITEM_ORIGIN      = ''
                                  ZZ_ITEM_DMS_ORIGIN  = ''
                                  ZZ_ITEM_IS_CRITICAL = ''
                  ).
                  APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                  MO_ORDER->ITEM_CHANGE( ).
                ENDIF.
              WHEN OTHERS.
            ENDCASE.

          ELSEIF ITEM-ITCANC = ABAP_FALSE AND MO_ORDER->MT_VBAP_DB[ POSNR = ITEM-POSNR ]-ITCANC = ABAP_TRUE. " AND ITEM-ZZ_ITEM_IDENTIFIER IS INITIAL.

            " Case 2. Item is Unrejected --> Rebuild Operation/Part with Item Details and update ETAG back to SAP Item

            CASE ITEM-ITCAT.
              WHEN 'P001' OR 'P008'.
*                LT_OPERATIONS_TMP = ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = ITEM-JOBS ORDER = MO_ORDER ).
                MO_XJS_OPERATION->CREATE_OPERATIONS(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                    SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                    REQUEST_BODY     = ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER IS_UNREJECTED = ABAP_TRUE )
                    IT_PARAMETERS    = VALUE #(
                                                ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                    )                " table for name value pairs
                  IMPORTING
                    RESPONSE_SUCCESS = CRTE_OPER_RESPONSE_SUCCESS
                    RESPONSE_ERROR   = CRTE_OPER_RESPONSE_ERROR
                ).
                IF CRTE_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
                  REFRESH MO_ORDER->MT_ITEM_DETAIL.
                  ITEM = VALUE #( BASE ITEM

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER   = JOB-ZZ_CC_IDENTIFIER
                                  ZZ_ITEM_IDENTIFIER = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-IDENTIFIER
                                  ZZ_ITEM_ETAG       = EXTRACT_ETAG( CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ETAG )
                                  ZZ_ITEM_ORIGIN     = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ORIGIN
                                  ZZ_ITEM_DMS_ORIGIN = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-DMSORIGIN
                  ).
                  APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                  MO_ORDER->ITEM_CHANGE( ).
                ELSE.
                ENDIF.
              WHEN 'P002' OR 'P009'.
*                LT_PARTS_TMP = ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = ITEM-JOBS ORDER = MO_ORDER ).
                MO_XJS_PART->CREATE_PARTS(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                    SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                    REQUEST_BODY     = ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER IS_UNREJECTED = ABAP_TRUE )
                    IT_PARAMETERS    = VALUE #(
                                                ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                    )                " table for name value pairs
                  IMPORTING
                    RESPONSE_SUCCESS = CRTE_PART_RESPONSE_SUCCESS
                    RESPONSE_ERROR   = CRTE_PART_RESPONSE_ERROR
                ).
                IF CRTE_PART_RESPONSE_SUCCESS IS NOT INITIAL.
                  ITEM = VALUE #( BASE ITEM

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER    = JOB-ZZ_CC_IDENTIFIER
                                  ZZ_ITEM_IDENTIFIER  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-IDENTIFIER
                                  ZZ_ITEM_ETAG        = EXTRACT_ETAG( CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ETAG )
                                  ZZ_ITEM_ORIGIN      = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ORIGIN
                                  ZZ_ITEM_DMS_ORIGIN  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-DMSORIGIN
                                  ZZ_ITEM_IS_CRITICAL = COND #( WHEN CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )
                  ).

                  APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                  MO_ORDER->ITEM_CHANGE( ).
                ELSE.
                ENDIF.
              WHEN OTHERS.
            ENDCASE.

          ELSE.

            IF ITEM-JOBS IS NOT INITIAL AND
               ITEM-JOBS <> '000000'    AND
               LINE_EXISTS( MO_ORDER->MT_JOB_COM[ JOBNR = ITEM-JOBS ] ).

              " Case 3. Item is moved to another job --> update corresponding Operation/Part and Update SAP Item with XJS Details
              IF LINE_EXISTS( MO_ORDER->MT_VBAP_DB[ POSNR = ITEM-POSNR ] ).
                IF ITEM-JOBS <> MO_ORDER->MT_VBAP_DB[ POSNR = ITEM-POSNR ]-JOBS.

                  DATA(OLD_JOBNR) = MO_ORDER->MT_VBAP_DB[ POSNR = ITEM-POSNR ]-JOBS.
                  DATA(OLD_JOB)   = MO_ORDER->MT_JOB_DB[ JOBNR = OLD_JOBNR ].

                  IF JOB-ZZ_CC_IDENTIFIER IS NOT INITIAL.
                    MO_XJS_CC->MOVE_CC(
                      EXPORTING
                        COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                        SERVER           = MS_SYSTEM_MAP-SERVER
                        IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                        REQUEST_BODY     = VALUE #(
                                                    OPERATION_IDENTIFIERS = COND #( WHEN ITEM-ITCAT = 'P001' OR ITEM-ITCAT = 'P008'
                                                                                    THEN VALUE #(
                                                                                                 ( CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER ) )
                                                                                                )
                                                                                   )
                                                    PART_IDENTIFIERS      = COND #( WHEN ITEM-ITCAT = 'P002' OR ITEM-ITCAT = 'P009'
                                                                                    THEN VALUE #(
                                                                                                 ( CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER ) )
                                                                                                )
                                                                                   )
                        )
                      IMPORTING
                        RESPONSE_SUCCESS = DATA(MOVE_CC_RESPONSE_SUCCESS)
                        RESPONSE_ERROR   = DATA(MOVE_CC_RESPONSE_ERROR)
                    ).
                    IF MOVE_CC_RESPONSE_ERROR IS NOT INITIAL.
                    ELSE.
                      REFRESH MO_ORDER->MT_ITEM_DETAIL.
                      ITEM = VALUE #( BASE ITEM

                                      CHGND               = 'U'
                                      SLCTD               = 'X'
                                      SLCTD_EXT           = 'X'

                                      ZZ_CC_IDENTIFIER    = JOB-ZZ_CC_IDENTIFIER
                                      ZZ_ITEM_IDENTIFIER  = COND #( WHEN ITEM-ITCAT = 'P001' OR ITEM-ITCAT = 'P008'
                                                                    THEN MOVE_CC_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-IDENTIFIER
                                                                    WHEN ITEM-ITCAT = 'P002' OR ITEM-ITCAT = 'P009'
                                                                    THEN MOVE_CC_RESPONSE_SUCCESS-PARTS[ 1 ]-IDENTIFIER )
                                      ZZ_ITEM_ETAG        = COND #( WHEN ITEM-ITCAT = 'P001' OR ITEM-ITCAT = 'P008'
                                                                    THEN EXTRACT_ETAG( MOVE_CC_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ETAG )
                                                                    WHEN ITEM-ITCAT = 'P002' OR ITEM-ITCAT = 'P009'
                                                                    THEN EXTRACT_ETAG( MOVE_CC_RESPONSE_SUCCESS-PARTS[ 1 ]-ETAG ) )
                                      ZZ_ITEM_ORIGIN      = COND #( WHEN ITEM-ITCAT = 'P001' OR ITEM-ITCAT = 'P008'
                                                                    THEN MOVE_CC_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ORIGIN
                                                                    WHEN ITEM-ITCAT = 'P002' OR ITEM-ITCAT = 'P009'
                                                                    THEN MOVE_CC_RESPONSE_SUCCESS-PARTS[ 1 ]-ORIGIN )
                                      ZZ_ITEM_DMS_ORIGIN  = COND #( WHEN ITEM-ITCAT = 'P001' OR ITEM-ITCAT = 'P008'
                                                                    THEN MOVE_CC_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-DMSORIGIN
                                                                    WHEN ITEM-ITCAT = 'P002' OR ITEM-ITCAT = 'P009'
                                                                    THEN MOVE_CC_RESPONSE_SUCCESS-PARTS[ 1 ]-DMSORIGIN )
                                      ZZ_ITEM_IS_CRITICAL = COND #( WHEN ( ITEM-ITCAT = 'P002' OR ITEM-ITCAT = 'P009' )
                                                                    THEN COND #( WHEN MOVE_CC_RESPONSE_SUCCESS-PARTS[ 1 ]-CRITICAL = 'X' THEN ABAP_TRUE ELSE ABAP_FALSE )
                                                                    ELSE ABAP_FALSE )
                      ).
                      APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                      MO_ORDER->ITEM_CHANGE( ).

                      REFRESH MO_ORDER->MT_JOB_DETAIL.
                      APPEND VALUE #( BASE OLD_JOB

                                      CHGND               = 'U'
                                      SLCTD               = 'X'
                                      SLCTD_EXT           = 'X'

                                      ZZ_CC_IDENTIFIER    = OLD_JOB-ZZ_CC_IDENTIFIER
                                      ZZ_CC_ETAG          = COND #( WHEN LINE_EXISTS( MOVE_CC_RESPONSE_SUCCESS-MOVEDFROMSOURCE[ IDENTIFIER = OLD_JOB-ZZ_CC_IDENTIFIER ] )
                                                                    THEN EXTRACT_ETAG( MOVE_CC_RESPONSE_SUCCESS-MOVEDFROMSOURCE[ IDENTIFIER = OLD_JOB-ZZ_CC_IDENTIFIER ]-ETAG ) )
                      ) TO MO_ORDER->MT_JOB_DETAIL.
                      MO_ORDER->JOB_CHANGE( ).

                      REFRESH MO_ORDER->MT_JOB_DETAIL.
                      APPEND VALUE #( BASE JOB

                                      CHGND               = 'U'
                                      SLCTD               = 'X'
                                      SLCTD_EXT           = 'X'

                                      ZZ_CC_IDENTIFIER    = JOB-ZZ_CC_IDENTIFIER
                                      ZZ_CC_ETAG          = EXTRACT_ETAG( MOVE_CC_RESPONSE_SUCCESS-ETAG )
                      ) TO MO_ORDER->MT_JOB_DETAIL.
                      MO_ORDER->JOB_CHANGE( ).
                    ENDIF.
                  ENDIF.


                ELSE.

                  " Case 4. Item is changed within normal conditions --> update corresponding Operation/Part and Update SAP Item with XJS Details
                  CASE ITEM-ITCAT.
                    WHEN 'P001' OR 'P008'.
                      MO_XJS_OPERATION->UPDATE_OPERATION(
                        EXPORTING
                          COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                          SERVER           = MS_SYSTEM_MAP-SERVER
                          IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
                          REQUEST_BODY     = ZCL_XJS_OPERATIONS=>UPDATE_ITEM2OPERATION( ITEM = CORRESPONDING #( ITEM ) )
                        IMPORTING
                          RESPONSE_SUCCESS = UPDT_OPER_RESPONSE_SUCCESS
                          RESPONSE_ERROR   = UPDT_OPER_RESPONSE_ERROR
                      ).
                      IF UPDT_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
                        " UPDATE ITEM WITH XENTRY DETAILS
                        REFRESH MO_ORDER->MT_ITEM_DETAIL.
                        APPEND VALUE #( BASE ITEM

                                        CHGND              = 'U'
                                        SLCTD              = 'X'
                                        SLCTD_EXT          = 'X'

                                        ZZ_ITEM_ETAG       = EXTRACT_ETAG( UPDT_OPER_RESPONSE_SUCCESS-ETAG )
                                        ZZ_ITEM_ORIGIN     = UPDT_OPER_RESPONSE_SUCCESS-ORIGIN
                                        ZZ_ITEM_DMS_ORIGIN = UPDT_OPER_RESPONSE_SUCCESS-DMSORIGIN
                        ) TO MO_ORDER->MT_ITEM_DETAIL.
                        MO_ORDER->ITEM_CHANGE( ).
                      ELSE.
                      ENDIF.
                    WHEN 'P002' OR 'P009'.
                      MO_XJS_PART->UPDATE_PARTS(
                        EXPORTING
                          COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                          SERVER           = MS_SYSTEM_MAP-SERVER
                          IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
                          REQUEST_BODY     = ZCL_XJS_PARTS=>UPDATE_ITEM2PART( ITEM = CORRESPONDING #( ITEM ) )
                        IMPORTING
                          RESPONSE_SUCCESS = UPDT_PART_RESPONSE_SUCCESS
                          RESPONSE_ERROR   = UPDT_PART_RESPONSE_ERROR
                      ).
                      IF UPDT_PART_RESPONSE_SUCCESS IS NOT INITIAL.
                        " UPDATE ITEM WITH XENTRY DETAILS
                        REFRESH MO_ORDER->MT_ITEM_DETAIL.
                        APPEND VALUE #( BASE ITEM

                                        CHGND              = 'U'
                                        SLCTD              = 'X'
                                        SLCTD_EXT          = 'X'

                                        ZZ_ITEM_ETAG       = EXTRACT_ETAG( UPDT_PART_RESPONSE_SUCCESS-ETAG )
                                        ZZ_ITEM_ORIGIN     = UPDT_PART_RESPONSE_SUCCESS-ORIGIN
                                        ZZ_ITEM_DMS_ORIGIN = UPDT_PART_RESPONSE_SUCCESS-DMSORIGIN
                        ) TO MO_ORDER->MT_ITEM_DETAIL.
                        MO_ORDER->ITEM_CHANGE( ).
                      ELSE.
                      ENDIF.
                    WHEN OTHERS.
                  ENDCASE.

                ENDIF.
              ENDIF.


            ENDIF.

          ENDIF.
      ENDCASE.
    ENDLOOP.

    LOOP AT MO_ORDER->MT_VBAP_DB INTO ITEM WHERE CHGND = 'D' AND POSNR IN LR_ITEMS_IGNORED.
*    LOOP AT MT_VBAP_DB INTO ITEM WHERE CHGND = 'D'.
      CASE ITEM-ITCAT.
        WHEN 'P001' OR 'P008'.    " DELETE OPERATION
*             NO CORRESPONDING OPERATION FOUND FOR THE CC, THEN PEFORM DELETE OPERATION ON THE CC
          MO_XJS_OPERATION->DELETE_OPERATION(
            EXPORTING
              COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
              SERVER           = MS_SYSTEM_MAP-SERVER
              IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
            IMPORTING
              RESPONSE_SUCCESS = DELETE_OPER_RESPONSE_SUCCESS
              RESPONSE_ERROR   = DELETE_OPER_RESPONSE_ERROR
          ).
          IF DELETE_OPER_RESPONSE_ERROR IS NOT INITIAL.
          ELSE.
          ENDIF.
        WHEN 'P002' OR 'P009'.    " DELETE PART
*             NO CORRESPONDING PART FOUND FOR THE CC, THEN PEFORM DELETE OPERATION ON THE CC
          MO_XJS_PART->DELETE_PARTS(
            EXPORTING
              COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
              SERVER           = MS_SYSTEM_MAP-SERVER
              IDENTIFIER       = CONV STRING( ITEM-ZZ_ITEM_IDENTIFIER )
            IMPORTING
              RESPONSE_SUCCESS = DELETE_PART_RESPONSE_SUCCESS
              RESPONSE_ERROR   = DELETE_PART_RESPONSE_ERROR
          ).
          IF DELETE_PART_RESPONSE_ERROR IS NOT INITIAL.
          ELSE.
          ENDIF.
        WHEN OTHERS.
      ENDCASE.
    ENDLOOP.

  ENDMETHOD.


  METHOD UPDATE_XJS_JOB_FROM_ORDER.

    DATA: LT_CC_CONTAINER TYPE ZXJST_TT_JOB_POST_REQ_CC,
          LT_UPDATED_IDS  TYPE TABLE_OF_STRINGS,
          LT_CC           TYPE ZXJST_TT_CC_REQ,

          JOB             TYPE /DBE/JOB_COM,
          ITEM            TYPE /DBE/VBAP_COM.

    CLEAR: JOB, ITEM.
*   IF THIS FLAG IS SET, IT MEANS DONT RUN THIS METHOD AS IT CAME FROM SYNC_ORD_GET EVENT.
    CHECK MO_ORDER->MV_MODIFIED = ABAP_TRUE.

    MO_ORDER->MS_DIALOG_CONTROL-AUTO_SAVE_ANSWER  = '1'.

*   We will probe the Order on all levels and check if we need to trigger an update
*   READ LINKED XENTRY JOB
    MO_XJS_JOB->GET_V2_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = ME->MS_SYSTEM_MAP-BUKRS
        SERVER           = ME->MS_SYSTEM_MAP-SERVER
        IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )
      IMPORTING
        RESPONSE_SUCCESS = GETBYID_RESPONSE_SUCCESS
        RESPONSE_ERROR   = GETBYID_RESPONSE_ERROR
    ).
    IF GETBYID_RESPONSE_SUCCESS IS NOT INITIAL.
      UPDATE_ORDER_HEADER( ).
      UPDATE_ORDER_SM( ).
      UPDATE_ORDER_CC( ).
      UPDATE_ORDER_ITEMS( ).
    ELSEIF GETBYID_RESPONSE_ERROR IS NOT INITIAL.
      MO_ORDER->ROLLBACK_INT( ).
    ENDIF.

  ENDMETHOD.


  METHOD APPEND_LTEXT.

    DATA:
      LS_COMMENT         TYPE /DBE/DAMA_STR_JOBLTEXT_COMMENT,
      LV_COMMENT         TYPE STRING,
      LV_OBJECTNAME      TYPE TDOBNAME,
      LS_LTEXT_COM       TYPE /DBE/LT_LTEXT_COM,
      LT_LTEXT_COM       TYPE /DBE/LT_LTEXT_COM_TT,
      LS_LTEXT           TYPE /DBE/LT_LTEXT,
      LT_LTEXT           TYPE /DBE/LT_LTEXT_TT,
      LO_CL_ORD_TEXT     TYPE REF TO /DBE/CL_ORD_TEXT,
      LT_LTEXT_INSTANCES TYPE /DBE/LT_LTEXT_INSTANCES_TT.

    IF IV_TDID IS INITIAL OR IV_STRING IS INITIAL.
      RETURN.
    ENDIF.

    DATA(LV_ORDER) = ME->MO_ORDER->MS_VBAK_COM-VBELN.

    CASE IV_TDOBJECT.
      WHEN /DBE/CL_LTEXT=>C_TDOBJECT_OHDR.
        LV_OBJECTNAME+0(10) = LV_ORDER.
      WHEN /DBE/CL_LTEXT=>C_TDOBJECT_OITM.
        LV_OBJECTNAME+0(10) = LV_ORDER.
        LV_OBJECTNAME+10(6) = IV_POSNR.
      WHEN /DBE/CL_LTEXT=>C_TDOBJECT_OJOB.
        LV_OBJECTNAME+0(10) = LV_ORDER.
        LV_OBJECTNAME+10(6) = IV_JOBNR.
      WHEN OTHERS.
        ASSERT 1 = 0.
    ENDCASE.

    CALL METHOD ME->CONV_STR2LTXT
      EXPORTING
        IV_STRING = IV_STRING
      IMPORTING
        ET_TLINE  = DATA(LT_NEW_LINE).

    LO_CL_ORD_TEXT ?= MO_ORDER->OBJECT_GET(
      IV_CLASSNAME = /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME
      IV_KEY       = /DBE/CL_ORD_TEXT=>CV_OBJECT_KEY
    ).

    IF LO_CL_ORD_TEXT IS NOT BOUND.
      MESSAGE E030(/DBE/OE) WITH /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME INTO DATA(LV_DUMMY).
      /DBME/CX_CMA_APP_ERROR=>RAISE_SY_MSG( ).
    ELSE.
*--> Get all the instance of the /dbm/cl_ltext, if exist.
      LT_LTEXT_INSTANCES =  LO_CL_ORD_TEXT->GET_ALL_INSTANCES( ).

      READ TABLE LT_LTEXT_INSTANCES ASSIGNING FIELD-SYMBOL(<LTEXT_INSTANCES>)
       WITH KEY TDOBJECT = IV_TDOBJECT
                TDNAME   = LV_OBJECTNAME.
    ENDIF.

    READ TABLE LS_LTEXT_COM-LTEXT INTO LS_LTEXT
        WITH KEY TDOBJECT = IV_TDOBJECT
                  TDNAME  = LV_OBJECTNAME
                  TDID    = IV_TDID
                  TDSPRAS = SY-LANGU.
    IF SY-SUBRC <> 0.
      LS_LTEXT = VALUE #(
                          TDOBJECT = IV_TDOBJECT
                          TDNAME   = LV_OBJECTNAME
                          TDID     = IV_TDID
                          TDSPRAS  = SY-LANGU
      ).
    ELSE.
      DATA(LT_OLD_LINES) = LS_LTEXT-TLINES.
    ENDIF.

    LS_LTEXT-CHNGD  = /DBE/CL_LTEXT=>C_CHANGE.
    LS_LTEXT-TLINES = LT_NEW_LINE.

    APPEND INITIAL LINE TO LS_LTEXT-TLINES ASSIGNING FIELD-SYMBOL(<LS_LINE>).
    <LS_LINE>-TDFORMAT = '/*'.

    LS_COMMENT-SPLITTER  = 'TEXTSPLITTER'.
    LS_COMMENT-CREATEDBY = SY-UNAME.

    GET TIME STAMP FIELD DATA(LV_TMSTMP).
    LS_COMMENT-CREATEDAT = LV_TMSTMP.

    CALL METHOD CL_ABAP_CONTAINER_UTILITIES=>FILL_CONTAINER_C
      EXPORTING
        IM_VALUE               = LS_COMMENT
      IMPORTING
        EX_CONTAINER           = <LS_LINE>-TDLINE
      EXCEPTIONS
        ILLEGAL_PARAMETER_TYPE = 1
        OTHERS                 = 2.

    APPEND LINES OF LT_OLD_LINES TO LS_LTEXT-TLINES.
    APPEND LS_LTEXT TO LT_LTEXT.
    APPEND VALUE #(
                    TDOBJECT = IV_TDOBJECT
                    TDNAME   = LV_OBJECTNAME
                    LTEXT    = LT_LTEXT
    ) TO LT_LTEXT_COM.

    UPDATE_LTEXT( IT_LTEXT_COM = LT_LTEXT_COM ).

  ENDMETHOD.


  METHOD CONV_STR2LTXT.

    DATA: LT_TDLINE TYPE STANDARD TABLE OF TDLINE.

    " Convert string to long text, i.e. (TDFORMAT, TDLINE) pairs
    CALL FUNCTION 'CONVERT_STRING_TO_TABLE'
      EXPORTING
        I_STRING         = IV_STRING
        I_TABLINE_LENGTH = 132
      TABLES
        ET_TABLE         = LT_TDLINE.

    CALL FUNCTION 'CONVERT_STREAM_TO_ITF_TEXT'
      TABLES
        TEXT_STREAM = LT_TDLINE
        ITF_TEXT    = ET_TLINE.

  ENDMETHOD.


  METHOD DETERMINE_ITEM_STATUS.

    DATA: LT_ACTION_FILTER TYPE RANGE OF /DBE/OE_ACTION.

    LT_ACTION_FILTER = VALUE #( SIGN = 'I' OPTION = 'EQ'
                                ( LOW = GC_ACTION-ATP )
                                ( LOW = GC_ACTION-GDSMVT_CREATE )
                                ( LOW = GC_ACTION-PROCUREMENT_SAVE )
                                ( LOW = GC_ACTION-TIMEBOOK_CONFIRM )
                              ).

    DATA(LT_STATUS_ALL) = GET_ITEM_STATUS( IV_ORDERID = IV_ORDERID
                                           IV_ITEMNO  = IV_ITEMNO ).

    LOOP AT LT_STATUS_ALL ASSIGNING FIELD-SYMBOL(<LS_STATUS>)
     WHERE ACTION IN LT_ACTION_FILTER[].

      CASE <LS_STATUS>-ACTION.
        WHEN GC_ACTION-ATP.
          DATA(LV_ATP) = <LS_STATUS>-STATUS.
        WHEN GC_ACTION-GDSMVT_CREATE.
          DATA(LV_GDSMVT_CREATE) = <LS_STATUS>-STATUS.
        WHEN GC_ACTION-PROCUREMENT_SAVE.
          DATA(LV_PROCUREMENT_SAVE) = <LS_STATUS>-STATUS.
        WHEN GC_ACTION-TIMEBOOK_CONFIRM.
          DATA(LV_TIMEBOOK_CONFIRM) = <LS_STATUS>-STATUS.
      ENDCASE.

    ENDLOOP.

    CASE LV_ATP.
      WHEN /DBE/CL_OE_STATUS_HANDLING=>C_OPEN.

        CASE LV_PROCUREMENT_SAVE.
          WHEN /DBE/CL_OE_STATUS_HANDLING=>C_OPEN.
            RV_STATUS = GC_ITEM_STATUS-UNAVAILABLE.
            RETURN.
          WHEN /DBE/CL_OE_STATUS_HANDLING=>C_COMPLETE
            OR /DBE/CL_OE_STATUS_HANDLING=>C_PARTIAL.
            RV_STATUS = GC_ITEM_STATUS-PROCURED.
            RETURN.
        ENDCASE.

      WHEN OTHERS.

        CASE LV_GDSMVT_CREATE.
          WHEN /DBE/CL_OE_STATUS_HANDLING=>C_OPEN.
            RV_STATUS = GC_ITEM_STATUS-AVAILABLE.
            RETURN.
          WHEN /DBE/CL_OE_STATUS_HANDLING=>C_COMPLETE
            OR /DBE/CL_OE_STATUS_HANDLING=>C_PARTIAL.
            RV_STATUS = GC_ITEM_STATUS-ISSUED.
            RETURN.
        ENDCASE.

    ENDCASE.

  ENDMETHOD.


  METHOD GET_ITEM_STATUS.

    DATA: LT_PSTYV_FILTER TYPE RANGE OF /DBE/VBAP-PSTYV.

    LT_PSTYV_FILTER = VALUE #( SIGN = 'I' OPTION = 'EQ'
                                ( LOW = '0001' )      " Labour
                                ( LOW = '0002' )      " Part
                                ( LOW = '0008' )      " Manual Labour
                                ( LOW = '0009' )      " Manual Part
                              ).

*    IF NOT LINE_EXISTS( MT_VBAPST[ VBELN = IV_ORDERID ] ).
    SELECT ITEM_STATUS~*
      FROM /DBE/OE_VBAPST AS ITEM_STATUS
      JOIN /DBE/VBAP AS ITEM ON ITEM~VBELN = ITEM_STATUS~VBELN AND ITEM~POSNR = ITEM_STATUS~POSNR
      INTO TABLE @DATA(MT_VBAPST)
     WHERE ITEM_STATUS~VBELN EQ @IV_ORDERID
       AND ITEM~PSTYV        IN @LT_PSTYV_FILTER.
*    ENDIF.

    LOOP AT MT_VBAPST ASSIGNING FIELD-SYMBOL(<LS_VBAPST>)
      WHERE VBELN = IV_ORDERID
        AND POSNR = IV_ITEMNO.

      APPEND <LS_VBAPST> TO RT_ITEMST.

    ENDLOOP.

  ENDMETHOD.


  METHOD IS_EDIT_MODE.

    IF MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/IF_OE_CONSTANTS=>C_ACTVT_CHANGE
    OR MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/IF_OE_CONSTANTS=>C_ACTVT_CREATE.
      RV_RESULT = ABAP_TRUE.
    ELSE.
      RV_RESULT = ABAP_FALSE.
    ENDIF.

  ENDMETHOD.


  METHOD IS_JOB_EXISTS.

    IF LINE_EXISTS( ME->MO_ORDER->MT_JOB_COM[ JOBNR = IV_JOBNR ] ).
      RV_EXISTS = ABAP_TRUE.
    ELSE.
      RV_EXISTS = ABAP_FALSE.
    ENDIF.

  ENDMETHOD.


  METHOD PREPARE_ITEM.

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
    LS_VBAK_COM = MO_ORDER->MS_VBAK_COM.
    CLEAR RS_RESULT.

    SELECT SINGLE
      FROM @MO_ORDER->MT_VBAP_COM AS ITEMS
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

                             JOBS                = JOBNR
                             TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                             SORT_NR             = SORTNR + 1

                             ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                             ZZ_ITEM_IDENTIFIER  = OPERATION-IDENTIFIER
                             ZZ_ITEM_ETAG        = EXTRACT_ETAG( OPERATION-ETAG )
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

                             JOBS                = JOBNR
                             TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                             SORT_NR             = SORTNR + 1

                             ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                             ZZ_ITEM_IDENTIFIER  = PART-IDENTIFIER
                             ZZ_ITEM_ETAG        = EXTRACT_ETAG( PART-ETAG )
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

        CALL FUNCTION '/DBE/P_MAT_AVAILABILITY'
          EXPORTING
            I_MATNR    = CONV MATNR( |{ PART-PARTNUMBER }| )
            I_WERKS    = MO_ORDER->MS_VBAK_COM-WERKS
            I_MEINS    = 'EA'
            I_ATP_LOCK = ABAP_TRUE
*              IMPORTING
*           E_VRFMG    = E_VRFMG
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
      LS_ITEM_DETAIL-POSNR    = MO_ORDER->GET_NEXT_POSNR( ).

      MOVE-CORRESPONDING LS_VBAK_COM TO LS_ITEM_DETAIL.

      LS_ITEM_DETAIL-ITOBJID  = LV_ITOBJID.
      LS_ITEM_DETAIL-ITCAT    = LS_ITCAT-ITCAT.
      LS_ITEM_DETAIL-PSTYV    = LS_ITCAT-PSTYV.
      LS_ITEM_DETAIL-PSTYLE   = LS_ITCAT-PSTYLE.
      CLEAR MO_ORDER->MT_ITEM_DETAIL[].
      APPEND LS_ITEM_DETAIL TO MO_ORDER->MT_ITEM_DETAIL[] ASSIGNING <LS_ITEM_DETAIL>.
      APPEND LS_ITEM_DETAIL TO LT_LBR_ITEM_DETAIL.

************************************************************************
* Prepare Order data for Pricing Simulation
************************************************************************
      "get pricing flowerpot
      LO_ORD_PRICING ?= MO_ORDER->OBJECT_GET(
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
              IS_VBAK_COM             = MO_ORDER->MS_VBAK_COM
              IT_INSTANCE_PRICING     = LT_INSTANCE_PRICING[]
            CHANGING
              CT_ITEM_DETAIL          = MO_ORDER->MT_ITEM_DETAIL[]
              CS_ITEM_DETAIL          = <LS_ITEM_DETAIL>
              CS_DIALOG_CONTROL       = MO_ORDER->MS_DIALOG_CONTROL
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
                I_VKORG             = MO_ORDER->MS_VBAK_COM-VKORG
                I_WERKS             = MO_ORDER->MS_VBAK_COM-WERKS
                I_BUKRS             = MO_ORDER->MS_VBAK_COM-BUKRS_VF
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
        <LS_ITEM_DETAIL> = VALUE #( LET ITEM_DESC      = XCO_CP=>STRING( OPERATION-DESCRIPTION )
                                        OPERATION_UNIT = COND #( WHEN OPERATION-OPERATIONUNIT  = 'H' OR OPERATION-OPERATIONUNIT = 'AW'  THEN 'STD' ELSE OPERATION-OPERATIONUNIT )
                                    IN
                                    BASE <LS_ITEM_DETAIL>

                                    JOBS                = JOBNR
                                    TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                                    SORT_NR             = SORTNR + 1

                                    ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                                    ZZ_ITEM_IDENTIFIER  = OPERATION-IDENTIFIER
                                    ZZ_ITEM_ETAG        = EXTRACT_ETAG( OPERATION-ETAG )
                                    ZZ_ITEM_ORIGIN      = OPERATION-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN  = OPERATION-DMSORIGIN

*                                    ITOBJID             = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ OPERATION-OPERATIONNUMBERSHORT }|
*                                                                  ELSE |{ LABOUR-LABVAL }| )
*                                    LABVAL              = COND #( WHEN LABOUR-LABVAL IS INITIAL THEN |{ OPERATION-OPERATIONNUMBERSHORT }|
*                                                                  ELSE |{ LABOUR-LABVAL }| )
*                                    MATNR18             = |LABOUR|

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
        <LS_ITEM_DETAIL> = VALUE #( LET ITEM_DESC = XCO_CP=>STRING( PART-DESCRIPTION )
                                    IN

                                    BASE <LS_ITEM_DETAIL>

                                    JOBS                = JOBNR
                                    TASKNR              = COND #( WHEN TASKNR IS INITIAL THEN JOBNR ELSE TASKNR )
                                    SORT_NR             = SORTNR + 1

                                    ZZ_CC_IDENTIFIER    = COND #( WHEN CC_IDENTIFIER IS NOT INITIAL THEN CC_IDENTIFIER )
                                    ZZ_ITEM_IDENTIFIER  = PART-IDENTIFIER
                                    ZZ_ITEM_ETAG        = EXTRACT_ETAG( PART-ETAG )
                                    ZZ_ITEM_ORIGIN      = PART-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN  = PART-DMSORIGIN
                                    ZZ_ITEM_IS_CRITICAL = COND #( WHEN PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )

*                                    ITOBJID             = |{ CC_PART-PARTNUMBER }|
                                    MATNR18             = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN '112233:MB' ELSE <LS_ITEM_DETAIL>-ITOBJID )
                                    MATNR40             = COND #( WHEN <LS_ITEM_DETAIL>-ITCAT = 'P009' THEN '112233:MB' ELSE <LS_ITEM_DETAIL>-ITOBJID )

                                    DESCR1              = ITEM_DESC->FROM( 1   )->TO( 40  )->VALUE
                                    DESCR2              = ITEM_DESC->FROM( 41  )->TO( 80  )->VALUE
                                    DESCR3              = ITEM_DESC->FROM( 81  )->TO( 120 )->VALUE
                                    DESCR4              = ITEM_DESC->FROM( 121 )->TO( 160 )->VALUE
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

      MO_ORDER->MO_STATUS->SET_ITEM(
        IV_ACTION = 'ITEM_CHANGE'                   " Status ID in Order Control
        IV_STATUS = 'C'                             " Status of the document
        IV_POSNR  = RS_RESULT-POSNR                 " Item Number
        IV_JOBNR  = RS_RESULT-JOBS                  " Job Number
        IV_TASKNR = RS_RESULT-JOBS                  " Task Number
      ).
    ENDIF.

    RS_RESULT-ZMENG  = ABS( RS_RESULT-ZMENG ).
    RS_RESULT-KWMENG = ABS( RS_RESULT-KWMENG ).
    RS_RESULT-KBMENG = ABS( RS_RESULT-KBMENG ).

  ENDMETHOD.


  METHOD PREPARE_JOB.

    IF JOB IS NOT INITIAL.

      RS_RESULT = VALUE #( LET TITLE    = XCO_CP=>STRING( CC-TITLE )
                               DMGCODE  = XCO_CP=>STRING( CC-DAMAGEKEYCODE )
                               DMGTEXT  = XCO_CP=>STRING( CC-DAMAGEKEYDEFECTTYPEDESCRIPTION )

                               SP_DESC  = XCO_CP=>STRING( SP-DESCRIPTION )
                               SMP_DESC = XCO_CP=>STRING( SMP-DESCRIPTION )
                           IN

                           BASE JOB

                           VBELN            = MO_ORDER->MS_VBAK_COM-VBELN
                           SYNC_JOB_TASK    = ABAP_TRUE                            " Synchronize Job and Task FLAG
                           DESCR1           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 1 )->TO( 40 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 1 )->TO( 40 )->VALUE
                                                      ELSE TITLE->FROM( 1 )->TO( 40 )->VALUE
                                                    )
                           DESCR2           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 41 )->TO( 80 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 41 )->TO( 80 )->VALUE
                                                      ELSE TITLE->FROM( 41 )->TO( 80 )->VALUE
                                                    )
                           DESCR3           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 81 )->TO( 120 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 81 )->TO( 120 )->VALUE
                                                      ELSE TITLE->FROM( 81 )->TO( 120 )->VALUE
                                                    )
                           DESCR4           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 121 )->TO( 160 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 121 )->TO( 160 )->VALUE
                                                      ELSE TITLE->FROM( 121 )->TO( 160 )->VALUE
                                                    )

                           ZZ_CC_TYPE       = COND #( WHEN SP IS INITIAL AND SMP IS INITIAL
                                                      THEN COND #(
                                                                   WHEN CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                                   WHEN CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                                   WHEN CC-TYPE = 'COMPLAINT'        THEN '3'
                                                                   WHEN CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                                   ELSE '1'
                                                                 )
                                                    )
                           ZZ_CC_IDENTIFIER = COND #(
                                                      WHEN SP IS NOT INITIAL THEN SP-IDENTIFIER
                                                      WHEN CC IS NOT INITIAL THEN CC-IDENTIFIER
                                                    )
                           ZZ_CC_ORIGIN     = COND #(
                                                      WHEN SP  IS NOT INITIAL THEN SP-ORIGIN
                                                      WHEN SMP IS NOT INITIAL THEN SMP-ORIGIN
                                                      ELSE CC-ORIGIN )
                           ZZ_CC_ETAG       = COND #(
                                                      WHEN SP IS NOT INITIAL THEN EXTRACT_ETAG( SP-ETAG )
                                                      WHEN CC IS NOT INITIAL THEN EXTRACT_ETAG( CC-ETAG )
                                                    )

                           Z_WTY_TYPE       = COND #( WHEN CC-DAMAGEKEYCODE     IS NOT INITIAL THEN DMGCODE->FROM( 1 )->TO( 2 )->VALUE )

*                           Z_DMG_CODE       = COND #( WHEN CC-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN CC-DAMAGEKEYCODE )
                           Z_DMG_CODE       = COND #( WHEN CC-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN CONDENSE( CC-DAMAGEKEYCODESCA7 ) )
                           Z_DMG_TEXT       = DMGTEXT->FROM( 1 )->TO( 100 )->VALUE

                           ZZ_SP_SELECTED   = COND #(
                                                      WHEN SP  IS NOT INITIAL THEN ABAP_TRUE
                                                      WHEN SMP IS NOT INITIAL THEN ABAP_TRUE
                                                      ELSE ABAP_FALSE )
                           ZZ_SP_PARENT_JOB = COND #(
                                                      WHEN SP  IS NOT INITIAL  THEN PARENT_JOBNR
                                                      WHEN SMP IS NOT INITIAL THEN PARENT_JOBNR
                                                      ELSE ABAP_FALSE )
           ).

    ELSE.

      RS_RESULT = VALUE #( LET TITLE    = XCO_CP=>STRING( CC-TITLE )
                               DMGCODE  = XCO_CP=>STRING( CC-DAMAGEKEYCODE )
                               DMGTEXT  = XCO_CP=>STRING( CC-DAMAGEKEYDEFECTTYPEDESCRIPTION )

                               SP_DESC  = XCO_CP=>STRING( SP-DESCRIPTION )
                               SMP_DESC = XCO_CP=>STRING( SMP-DESCRIPTION )
                           IN

                           VBELN            = MO_ORDER->MS_VBAK_COM-VBELN
                           JOBNR            = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL
                                                      THEN COND #( WHEN SP-DMSEXTERNALID IS NOT INITIAL THEN SP-DMSEXTERNALID ELSE MO_ORDER->GET_NEXT_JOBNR( ) )
                                                      WHEN SP IS INITIAL AND SMP IS NOT INITIAL
                                                      THEN COND #( WHEN SMP-DMSEXTERNALID IS NOT INITIAL THEN SMP-DMSEXTERNALID ELSE MO_ORDER->GET_NEXT_JOBNR( ) )
                                                      WHEN CC IS NOT INITIAL
                                                      THEN COND #( WHEN CC-DMSEXTERNALID IS NOT INITIAL THEN CC-DMSEXTERNALID ELSE MO_ORDER->GET_NEXT_JOBNR( ) )
                                                    )
*                           JOBNR            = COND #( WHEN CC-DMSEXTERNALID IS NOT INITIAL THEN CC-DMSEXTERNALID ELSE MO_ORDER->GET_NEXT_JOBNR( ) )

                           SYNC_JOB_TASK    = ABAP_TRUE                            " Synchronize Job and Task FLAG
                           DESCR1           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 1 )->TO( 40 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 1 )->TO( 40 )->VALUE
                                                      ELSE TITLE->FROM( 1 )->TO( 40 )->VALUE
                                                    )
                           DESCR2           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 41 )->TO( 80 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 41 )->TO( 80 )->VALUE
                                                      ELSE TITLE->FROM( 41 )->TO( 80 )->VALUE
                                                    )
                           DESCR3           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 81 )->TO( 120 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 81 )->TO( 120 )->VALUE
                                                      ELSE TITLE->FROM( 81 )->TO( 120 )->VALUE
                                                    )
                           DESCR4           = COND #(
                                                      WHEN SP IS NOT INITIAL AND SMP IS INITIAL     THEN SP_DESC->FROM( 121 )->TO( 160 )->VALUE
                                                      WHEN SP IS     INITIAL AND SMP IS NOT INITIAL THEN SMP_DESC->FROM( 121 )->TO( 160 )->VALUE
                                                      ELSE TITLE->FROM( 121 )->TO( 160 )->VALUE
                                                    )

*                           JSTAT            = 'J050' " TECHNICALLY COMPLETE

                           ZZ_CC_TYPE       = COND #( WHEN SP IS INITIAL AND SMP IS INITIAL
                                                      THEN COND #(
                                                                   WHEN CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                                   WHEN CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                                   WHEN CC-TYPE = 'COMPLAINT'        THEN '3'
                                                                   WHEN CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                                   ELSE '1'
                                                                 )
                                                    )
                           ZZ_CC_IDENTIFIER = COND #(
                                                      WHEN SP IS NOT INITIAL THEN SP-IDENTIFIER
                                                      WHEN CC IS NOT INITIAL THEN CC-IDENTIFIER
                                                    )
                           ZZ_CC_ORIGIN     = COND #(
                                                      WHEN SP  IS NOT INITIAL THEN SP-ORIGIN
                                                      WHEN SMP IS NOT INITIAL THEN SMP-ORIGIN
                                                      ELSE CC-ORIGIN )
                           ZZ_CC_ETAG       = COND #(
                                                      WHEN SP IS NOT INITIAL THEN EXTRACT_ETAG( SP-ETAG )
                                                      WHEN CC IS NOT INITIAL THEN EXTRACT_ETAG( CC-ETAG )
                                                    )

                           Z_WTY_TYPE       = COND #( WHEN CC-DAMAGEKEYCODE     IS NOT INITIAL THEN DMGCODE->FROM( 1 )->TO( 2 )->VALUE )
*                           Z_DMG_CODE       = COND #( WHEN CC-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN CC-DAMAGEKEYCODE )
                           Z_DMG_CODE       = COND #( WHEN CC-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN CONDENSE( CC-DAMAGEKEYCODESCA7 ) )
                           Z_DMG_TEXT       = DMGTEXT->FROM( 1 )->TO( 100 )->VALUE

                           ZZ_SP_SELECTED   = COND #(
                                                      WHEN SP  IS NOT INITIAL THEN ABAP_TRUE
                                                      WHEN SMP IS NOT INITIAL THEN ABAP_TRUE
                                                      ELSE ABAP_FALSE )
                           ZZ_SP_PARENT_JOB = COND #(
                                                      WHEN SP  IS NOT INITIAL  THEN PARENT_JOBNR
                                                      WHEN SMP IS NOT INITIAL THEN PARENT_JOBNR
                                                      ELSE ABAP_FALSE )
           ).

    ENDIF.

    CHECK CC IS NOT INITIAL.

*     SHOULD EXTRACT DESCRIPTION TO BE ADDED AS LONG TEXT
    DATA(CUSTOMER_STATEMENT_NOTE) = XCO_CP=>STRING( CC-CUSTOMERSTATEMENTNOTE ).
    APPEND_LTEXT(
      IV_JOBNR    = RS_RESULT-JOBNR               " Job Number
      IV_STRING   = CUSTOMER_STATEMENT_NOTE->VALUE
      IV_TDOBJECT = '/DBE/O_JOB'                  " Texts: application object
      IV_TDID     = 'Z001'                        " Text ID
    ).

    DATA(CAUSE)                   = XCO_CP=>STRING( CC-CAUSE ).
    APPEND_LTEXT(
      IV_JOBNR    = RS_RESULT-JOBNR               " Job Number
      IV_STRING   = CAUSE->VALUE
      IV_TDOBJECT = '/DBE/O_JOB'                  " Texts: application object
      IV_TDID     = 'Z002'                        " Text ID
    ).

    IF CC-CORRECTION IS NOT INITIAL.
      DATA(CORRECTION)              = XCO_CP=>STRING( CC-CORRECTION ).
      APPEND_LTEXT(
        IV_JOBNR    = RS_RESULT-JOBNR               " Job Number
        IV_STRING   = CORRECTION->VALUE
        IV_TDOBJECT = '/DBE/O_JOB'                  " Texts: application object
        IV_TDID     = 'Z003'                        " Text ID
      ).
    ENDIF.

    IF CC-REMEDY IS NOT INITIAL.
      DATA(REMEDY)                  = XCO_CP=>STRING( CC-REMEDY ).
      APPEND_LTEXT(
        IV_JOBNR    = RS_RESULT-JOBNR               " Job Number
        IV_STRING   = REMEDY->VALUE
        IV_TDOBJECT = '/DBE/O_JOB'                  " Texts: application object
        IV_TDID     = 'Z003'                        " Text ID
      ).
    ENDIF.

  ENDMETHOD.


  METHOD PROCESS_ITEM.

    DATA: LT_ITEM_INS    TYPE /DBE/S_POS_TT,
          LS_ITEM_DETAIL TYPE /DBE/S_POS.

    CLEAR ET_ITEM_DETAIL.

    SET_EDIT_MODE( ).

*** DELETE SECTION
    REFRESH MO_ORDER->MT_ITEM_DETAIL.
    LOOP AT IT_ITEM_DETAIL_DEL ASSIGNING FIELD-SYMBOL(<LS_ITEM_DETAIL_DEL>).

      READ TABLE MO_ORDER->MT_VBAP_COM INTO  DATA(LS_ITEM_COM)
       WITH KEY POSNR = <LS_ITEM_DETAIL_DEL>-POSNR.
      CHECK SY-SUBRC = 0.

      MO_ORDER->SET_EXT_SLCTD(
        EXPORTING
          IV_INDEX        = SY-TABIX
          IV_TABNAME      = 'MT_VBAP_COM'
        EXCEPTIONS
          PARAMETER_ERROR = 1
          OTHERS          = 2 ).
      IF SY-SUBRC <> 0.
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
      ENDIF.

      DATA(LV_SET_DEL) = ABAP_TRUE.

    ENDLOOP.

    IF  LV_SET_DEL = ABAP_TRUE.
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_DELETE ).
    ENDIF.


*** INSERT SECTION
    REFRESH MO_ORDER->MT_ITEM_DETAIL.
    IF IT_ITEM_DETAIL_INS IS NOT INITIAL.
      LOOP AT IT_ITEM_DETAIL_INS ASSIGNING FIELD-SYMBOL(<LS_ITEM_DETAIL_INS>).
        APPEND VALUE #( BASE
                        <LS_ITEM_DETAIL_INS>
                        POSNR = COND #( WHEN <LS_ITEM_DETAIL_INS>-POSNR IS NOT INITIAL THEN <LS_ITEM_DETAIL_INS>-POSNR ELSE MO_ORDER->GET_NEXT_POSNR( ) ) "IV_CONSIDER_DETAIL = ABAP_TRUE ) )
                      ) TO MO_ORDER->MT_ITEM_DETAIL.
      ENDLOOP.
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW ).
    ENDIF.

** UPDATE SECTION
    REFRESH MO_ORDER->MT_ITEM_DETAIL.
    IF IT_ITEM_DETAIL_UPD IS NOT INITIAL.
      MO_ORDER->MT_ITEM_DETAIL = IT_ITEM_DETAIL_UPD.
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ).
    ENDIF.

    ET_ITEM_DETAIL = MO_ORDER->MT_VBAP_COM.
    REFRESH: MT_ITEM_DETAIL_INS,
             MT_ITEM_DETAIL_UPD,
             MT_ITEM_DETAIL_DEL.

  ENDMETHOD.


  METHOD PROCESS_JOB.

    DATA LS_JOB_COM TYPE /DBE/JOB_COM.

    CLEAR ET_JOB_DETAIL.
    SET_EDIT_MODE( ).

    IF IV_JOB_EVENT IS NOT INITIAL.

      REFRESH MO_ORDER->MT_JOB_DETAIL.
      MO_ORDER->RESET_EXT_SLCTD(
        EXPORTING
          IV_TABNAME      = 'MT_JOB_COM'
        EXCEPTIONS
          PARAMETER_ERROR = 1
          OTHERS          = 2
      ).
      IF SY-SUBRC <> 0.
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
      ELSE.
        LOOP AT IT_JOB_DETAIL_UPD ASSIGNING FIELD-SYMBOL(<LS_JOB_DETAIL_EVT>).

          READ TABLE MO_ORDER->MT_JOB_COM WITH KEY JOBNR = <LS_JOB_DETAIL_EVT>-JOBNR TRANSPORTING NO FIELDS.
          CHECK SY-SUBRC = 0.

          MO_ORDER->SET_EXT_SLCTD(
            EXPORTING
              IV_INDEX        = SY-TABIX
              IV_TABNAME      = 'MT_JOB_COM'
            EXCEPTIONS
              PARAMETER_ERROR = 1
              OTHERS          = 2 ).
          IF SY-SUBRC <> 0.
            RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
          ENDIF.

          APPEND <LS_JOB_DETAIL_EVT> TO MO_ORDER->MT_JOB_DETAIL.

          DATA(LV_MATCHED) = ABAP_TRUE.

        ENDLOOP.

        IF LV_MATCHED = ABAP_TRUE.
          CALL_ORDER_ENGINE( IV_JOB_EVENT ).
        ENDIF.
      ENDIF.

    ELSE.

*** DELETE SECTION
      REFRESH MO_ORDER->MT_JOB_DETAIL.
      MO_ORDER->RESET_EXT_SLCTD(
        EXPORTING
          IV_TABNAME      = 'MT_JOB_COM'
        EXCEPTIONS
          PARAMETER_ERROR = 1
          OTHERS          = 2
      ).
      IF SY-SUBRC <> 0.
        RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
      ELSE.
        LOOP AT IT_JOB_DETAIL_DEL ASSIGNING FIELD-SYMBOL(<LS_JOB_DETAIL_DEL>) WHERE JOBNR <> '000000'.

          READ TABLE MO_ORDER->MT_JOB_COM WITH KEY JOBNR = <LS_JOB_DETAIL_DEL>-JOBNR TRANSPORTING NO FIELDS.
          CHECK SY-SUBRC = 0.

          MO_ORDER->SET_EXT_SLCTD(
            EXPORTING
              IV_INDEX        = SY-TABIX
              IV_TABNAME      = 'MT_JOB_COM'
            EXCEPTIONS
              PARAMETER_ERROR = 1
              OTHERS          = 2 ).
          IF SY-SUBRC <> 0.
            RAISE EXCEPTION TYPE /DBE/CX_OE_INTERNAL_ERROR.
          ENDIF.

          DATA(LV_SET_DEL) = ABAP_TRUE.

        ENDLOOP.

        IF LV_SET_DEL = ABAP_TRUE.
          CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_DELETE ).
        ENDIF.
      ENDIF.


*** INSERT SECTION
      REFRESH MO_ORDER->MT_JOB_DETAIL.
      LOOP AT IT_JOB_DETAIL_INS ASSIGNING FIELD-SYMBOL(<LS_JOB_DETAIL_INS>).

        APPEND INITIAL LINE TO MO_ORDER->MT_JOB_DETAIL ASSIGNING FIELD-SYMBOL(<LS_JOB_DETAIL>).
        <LS_JOB_DETAIL> = <LS_JOB_DETAIL_INS>.

      ENDLOOP.

      IF MO_ORDER->MT_JOB_DETAIL IS NOT INITIAL.
        CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_NEW ).
      ENDIF.

*** UPDATE SECTION
      REFRESH MO_ORDER->MT_JOB_DETAIL.
      LOOP AT IT_JOB_DETAIL_UPD ASSIGNING FIELD-SYMBOL(<LS_JOB_DETAIL_UPD>).
        APPEND <LS_JOB_DETAIL_UPD> TO MO_ORDER->MT_JOB_DETAIL.
      ENDLOOP.

      IF MO_ORDER->MT_JOB_DETAIL IS NOT INITIAL.
        CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_CHANGE ).
      ENDIF.

    ENDIF.

    ET_JOB_DETAIL = MO_ORDER->MT_JOB_COM.
    DELETE ET_JOB_DETAIL WHERE JOBNR = '000000'.

    REFRESH: MT_JOB_DETAIL_INS,
             MT_JOB_DETAIL_UPD,
             MT_JOB_DETAIL_DEL.

  ENDMETHOD.


  METHOD SET_EDIT_MODE.

    IF NOT IS_EDIT_MODE( ).
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ACTVT_CHANGE ).
    ENDIF.

  ENDMETHOD.


  METHOD SYNC_ORDER_CC.
*& --------------------------------------------------------------------------------------------- *
*&                             D A T A       D E C L A R A T I O N
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
    DATA: ITEM   TYPE /DBE/S_POS,
          JOB    TYPE /DBE/JOB_COM,
          JOB2SP TYPE /DBE/JOB_COM.

    " BEFORE ATTEMPTING TO DELETE A JOB, IT SHOULD VALIDATE THAT ALL ITEMS IF THEY EXIST IN STATUS MANAGEMENT ARE NOT COMPLETED
    DATA: RESTORE_CC TYPE XFELD.

*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *

    " DELETE CUSTOMER CONCERN
    CLEAR: JOB, RESTORE_CC.
    LOOP AT MO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000' AND REJECTED = SPACE AND JOB_TYPE IN MR_CC_JOB_TYPE AND ZZ_SM_SELECTED = ABAP_FALSE.

      CASE JOB-ZZ_SP_SELECTED.
        WHEN ABAP_FALSE.    " THIS IS A CUSTOMER CONCERN
          IF NOT LINE_EXISTS( GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).

            LOOP AT MO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.

              CASE ITEM-ITCAT.
                WHEN 'P001' OR 'P008'.
                  IF MO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'TIMEBOOK_CONFIRM'                " Status ID in Order Control
                                                       IV_POSNR  = ITEM-POSNR                        " Item Number of the SD Document
                     ) = 'C'.
                    RESTORE_CC = ABAP_TRUE.
                    EXIT.
                  ENDIF.
                WHEN 'P002' OR 'P009'.
                  IF MO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'GDSMVT_CREATE'                   " Status ID in Order Control
                                                       IV_POSNR  = ITEM-POSNR                        " Item Number of the SD Document
                     ) = 'C'.
                    RESTORE_CC = ABAP_TRUE.
                    EXIT.
                  ENDIF.
                WHEN OTHERS.
              ENDCASE.

            ENDLOOP.

            IF RESTORE_CC = ABAP_FALSE.
              APPEND VALUE #( BASE JOB
                              CHGND = 'D'
                            ) TO MT_JOB_DETAIL_DEL.
              PROCESS_JOB(
                EXPORTING
                  IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
                  IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
                  IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
                IMPORTING
                  ET_JOB_DETAIL     = MT_JOB_COM
              ).
            ELSE.

              DATA: LT_CC TYPE ZXJST_TT_CC_REQ,
                    LS_CC TYPE ZXJST_T_CC_REQ.

              LS_CC = ZCL_XJS_CUSTOMER_CONCERNS=>CREATE_JOB2CC( JOBNR = JOB-JOBNR ORDER = MO_ORDER WITH_PARTS_OPERATIONS = ABAP_TRUE ).
              APPEND LS_CC TO LT_CC.

              MO_XJS_CC->CREATE_CC(
                EXPORTING
                  COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                  SERVER           = MS_SYSTEM_MAP-SERVER
                  REQUEST_BODY     = LT_CC
                  IT_PARAMETERS    = VALUE #(
                                              (  NAME = 'jobIdentifier' VALUE = MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )                 " table for name value pairs
                                            )
                IMPORTING
                  RESPONSE_SUCCESS = DATA(CREATE_CC_RESPONSE_SUCCESS)
                  RESPONSE_ERROR   = DATA(CREATE_CC_RESPONSE_ERROR)
              ).
              IF CREATE_CC_RESPONSE_SUCCESS IS NOT INITIAL.
                IF LINE_EXISTS( CREATE_CC_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
                  DATA(CREATED_CC) = CREATE_CC_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].
                  REFRESH MO_ORDER->MT_JOB_DETAIL.
                  APPEND VALUE #( BASE JOB
                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'
                                  ZZ_CC_IDENTIFIER    = CREATED_CC-IDENTIFIER
                                  ZZ_CC_ETAG          = EXTRACT_ETAG( CREATED_CC-ETAG )
                                  ZZ_CC_ORIGIN        = CREATED_CC-ORIGIN
                                  ZZ_CC_TYPE          = COND #(
                                                                WHEN CREATED_CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                                WHEN CREATED_CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                                WHEN CREATED_CC-TYPE = 'COMPLAINT'        THEN '3'
                                                                WHEN CREATED_CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                              )
                                  ZZ_SM_SELECTED      = ''
                                  ZZ_TERMINATION_DATE = ''
                                  ZZ_RETENTION_TIME   = ''
                  ) TO MO_ORDER->MT_JOB_DETAIL.
                  APPEND VALUE #( BASE JOB
                                  CHGND  = 'U' ) TO MT_JOB_DETAIL_UPD.

                  PROCESS_JOB(
                    EXPORTING
                      IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
                      IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
                      IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
                    IMPORTING
                      ET_JOB_DETAIL     = MT_JOB_COM
                  ).

                  LOOP AT MO_ORDER->MT_VBAP_COM INTO DATA(JOB_ITEM) WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
                    LOOP AT CREATED_CC-OPERATIONS INTO DATA(CC_OPERATION).
                      IF LINE_EXISTS( CREATED_CC-OPERATIONS[ DMSEXTERNALID = JOB-JOBNR OPERATIONNUMBERSHORT = JOB_ITEM-ITOBJID ] ).
                        REFRESH MO_ORDER->MT_ITEM_DETAIL.
                        APPEND VALUE #( BASE JOB_ITEM
                                        CHGND               = 'U'
                                        SLCTD               = 'X'
                                        SLCTD_EXT           = 'X'
                                        ZZ_CC_IDENTIFIER    = CREATED_CC-IDENTIFIER
                                        ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                                        ZZ_ITEM_ETAG        = EXTRACT_ETAG( CC_OPERATION-ETAG )
                                        ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                                        ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN
                        ) TO MO_ORDER->MT_ITEM_DETAIL.
                        APPEND VALUE #( BASE JOB_ITEM
                                        CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

                        PROCESS_ITEM(
                          EXPORTING
                            IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                            IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                            IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                          IMPORTING
                            ET_ITEM_DETAIL     = MT_VBAP_COM
                        ).
                      ENDIF.
                    ENDLOOP.

                    LOOP AT CREATED_CC-PARTS INTO DATA(CC_PART).
                      IF LINE_EXISTS( CREATED_CC-PARTS[ DMSEXTERNALID = JOB-JOBNR PARTNUMBER = JOB_ITEM-ITOBJID ] ).
                        REFRESH MO_ORDER->MT_ITEM_DETAIL.
                        APPEND VALUE #( BASE JOB_ITEM
                                        CHGND               = 'U'
                                        SLCTD               = 'X'
                                        SLCTD_EXT           = 'X'
                                        ZZ_CC_IDENTIFIER    = CREATED_CC-IDENTIFIER
                                        ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                                        ZZ_ITEM_ETAG        = EXTRACT_ETAG( CC_PART-ETAG )
                                        ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                                        ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                                        ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )
                        ) TO MO_ORDER->MT_ITEM_DETAIL.
                        APPEND VALUE #( BASE JOB_ITEM
                                        CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

                        PROCESS_ITEM(
                          EXPORTING
                            IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                            IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                            IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                          IMPORTING
                            ET_ITEM_DETAIL     = MT_VBAP_COM
                        ).
                      ENDIF.
                    ENDLOOP.
                  ENDLOOP.
                ENDIF.

              ENDIF.


            ENDIF.
          ENDIF.
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
        WHEN ABAP_TRUE.   " THIS IS A SERVICE PACKAGE UNDER A PARENT CUSTOMER CONCERN

      ENDCASE.

    ENDLOOP.
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
    LOOP AT GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS INTO DATA(CC).

      " NEW CUSTOMER CONCERN
      IF CC-DMSEXTERNALID IS INITIAL OR
         ( NOT LINE_EXISTS( MO_ORDER->MT_JOB_COM[ JOBNR = CC-DMSEXTERNALID ] ) ).

        " IN THIS CASE, CC AND ALL IT'S ITEMS (PARTS/OPERATIONS) ARE NEW ADDITIONS TO THE VSS ORDER
        JOB = PREPARE_JOB( CC = CC ).
        APPEND JOB TO MT_JOB_DETAIL_INS.

        PROCESS_JOB(
          EXPORTING
            IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
            IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
            IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
          IMPORTING
            ET_JOB_DETAIL     = MT_JOB_COM
        ).

        " NEW OPERATION
        LOOP AT CC-OPERATIONS INTO CC_OPERATION.
          CLEAR ITEM.
          " PREPARE NEW ITEM
          ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                               CC_IDENTIFIER = CC-IDENTIFIER
                               OPERATION     = CC_OPERATION ).
          APPEND VALUE #( BASE ITEM
                          CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

          PROCESS_ITEM(
            EXPORTING
              IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
              IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
              IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
            IMPORTING
              ET_ITEM_DETAIL     = MT_VBAP_COM
          ).
        ENDLOOP.

        " NEW PART
        LOOP AT CC-PARTS INTO CC_PART.
          CLEAR ITEM.
          " PREPARE NEW ITEM
          ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                               CC_IDENTIFIER = CC-IDENTIFIER
                               PART          = CC_PART ).
          APPEND VALUE #( BASE ITEM
                          CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

          PROCESS_ITEM(
            EXPORTING
              IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
              IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
              IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
            IMPORTING
              ET_ITEM_DETAIL     = MT_VBAP_COM
          ).
        ENDLOOP.

        CONTINUE.
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
        " UPDATE CUSTOMER CONCERN
      ELSEIF LINE_EXISTS( MO_ORDER->MT_JOB_COM[ JOBNR = CC-DMSEXTERNALID ] ).

        JOB = MO_ORDER->MT_JOB_COM[ JOBNR = CC-DMSEXTERNALID ].

        IF JOB-ZZ_CC_ETAG <> EXTRACT_ETAG( CC-ETAG ).
          JOB = PREPARE_JOB( JOB = JOB CC = CC ).
          APPEND VALUE #( BASE JOB
                          CHGND  = 'U' ) TO MT_JOB_DETAIL_UPD.
          PROCESS_JOB(
            EXPORTING
              IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
              IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
              IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
            IMPORTING
              ET_JOB_DETAIL     = MT_JOB_COM
          ).
        ENDIF.

        " CHECK IF OPERATIONS OR PARTS WERE DELETED FROM CUSTOMER CONCERN ON XENTRY
        LOOP AT MO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
          CASE ITEM-ITCAT.
            WHEN 'P001' OR 'P008'.
              IF NOT LINE_EXISTS( CC-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ] ).

                IF MO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'TIMEBOOK_CONFIRM'                  " Status ID in Order Control
                                                     IV_POSNR  = ITEM-POSNR                          " Item Number of the SD Document
                                                   ) <> 'C'.
                  APPEND VALUE #( BASE ITEM
                                  CHGND  = 'D' ) TO MT_ITEM_DETAIL_DEL.

                  PROCESS_ITEM(
                    EXPORTING
                      IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                      IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                      IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                    IMPORTING
                      ET_ITEM_DETAIL     = MT_VBAP_COM
                  ).

                ELSE.

                  " RESTORE THE OPERATION BACK INTO XJS
                  MO_XJS_OPERATION->CREATE_OPERATIONS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                      SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                      REQUEST_BODY     = ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER )
                      IT_PARAMETERS    = VALUE #(
                                                  ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                      )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(CRTE_OPER_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(CRTE_OPER_RESPONSE_ERROR)
                  ).
                  IF CRTE_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    ITEM = VALUE #( BASE ITEM

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER   = JOB-ZZ_CC_IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-IDENTIFIER
                                    ZZ_ITEM_ETAG       = EXTRACT_ETAG( CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ETAG )
                                    ZZ_ITEM_ORIGIN     = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-DMSORIGIN
                    ).
                    APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM
                                    CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

                    PROCESS_ITEM(
                      EXPORTING
                        IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                        IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                        IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                      IMPORTING
                        ET_ITEM_DETAIL     = MT_VBAP_COM
                    ).
                  ELSE.
                  ENDIF.
                ENDIF.

              ENDIF.

            WHEN 'P002' OR 'P009'.
              IF NOT LINE_EXISTS( CC-PARTS[ DMSEXTERNALID = ITEM-POSNR ] ).

                IF MO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'GDSMVT_CREATE'                     " Status ID in Order Control
                                                     IV_POSNR  = ITEM-POSNR                        " Item Number of the SD Document
                                                   ) <> 'C'.
                  APPEND VALUE #( BASE ITEM
                                  CHGND  = 'D' ) TO MT_ITEM_DETAIL_DEL.

                  PROCESS_ITEM(
                    EXPORTING
                      IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                      IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                      IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                    IMPORTING
                      ET_ITEM_DETAIL     = MT_VBAP_COM
                  ).

                ELSE.

                  " RESTORE THE PART BACK INTO XJS
                  MO_XJS_PART->CREATE_PARTS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                      SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                      REQUEST_BODY     = ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER )
                      IT_PARAMETERS    = VALUE #(
                                                  ( NAME = 'customerConcernIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                      )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(CRTE_PART_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(CRTE_PART_RESPONSE_ERROR)
                  ).
                  IF CRTE_PART_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    ITEM = VALUE #( BASE ITEM

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = JOB-ZZ_CC_IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-IDENTIFIER
                                    ZZ_ITEM_ETAG        = EXTRACT_ETAG( CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ETAG )
                                    ZZ_ITEM_ORIGIN      = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-DMSORIGIN
                                    ZZ_ITEM_IS_CRITICAL = COND #( WHEN CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )
                    ).

                    APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM
                                    CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

                    PROCESS_ITEM(
                      EXPORTING
                        IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                        IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                        IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                      IMPORTING
                        ET_ITEM_DETAIL     = MT_VBAP_COM
                    ).
                  ELSE.
                  ENDIF.
                ENDIF.

              ENDIF.

            WHEN OTHERS.
          ENDCASE.

        ENDLOOP.

        LOOP AT CC-OPERATIONS INTO CC_OPERATION.
          CLEAR ITEM.
          " NEW OPERATION
          IF CC_OPERATION-DMSEXTERNALID IS INITIAL OR
             ( NOT LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = CC_OPERATION-DMSEXTERNALID ] ) ).

            " PREPARE NEW ITEM
            ITEM = PREPARE_ITEM(
                                 IS_ITEM       = COND #( WHEN CC_OPERATION-DMSEXTERNALID IS NOT INITIAL AND
                                                              LINE_EXISTS( MO_ORDER->MT_VBAP_DB[ POSNR = CC_OPERATION-DMSEXTERNALID ] )
                                                         THEN MO_ORDER->MT_VBAP_DB[ POSNR = CC_OPERATION-DMSEXTERNALID ] )
                                 JOBNR         = JOB-JOBNR
                                 CC_IDENTIFIER = CC-IDENTIFIER
                                 OPERATION     = CC_OPERATION ).
            APPEND VALUE #( BASE ITEM
                            CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

            PROCESS_ITEM(
              EXPORTING
                IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
              IMPORTING
                ET_ITEM_DETAIL     = MT_VBAP_COM
            ).

          ELSEIF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = CC_OPERATION-DMSEXTERNALID ] ).

            ITEM = MO_ORDER->MT_VBAP_COM[ POSNR = CC_OPERATION-DMSEXTERNALID ].

            IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( CC_OPERATION-ETAG ).
              " UPDATE ITEM WITH OPERATION DATA
              ITEM = PREPARE_ITEM(
                IS_ITEM       = ITEM
                JOBNR         = JOB-JOBNR
                CC_IDENTIFIER = CC-IDENTIFIER
                OPERATION     = CC_OPERATION
              ).
              APPEND VALUE #( BASE ITEM
                              CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

              PROCESS_ITEM(
                EXPORTING
                  IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                  IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                  IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                IMPORTING
                  ET_ITEM_DETAIL     = MT_VBAP_COM
              ).
            ENDIF.

          ENDIF.

        ENDLOOP.

        LOOP AT CC-PARTS INTO CC_PART.
          CLEAR ITEM.
          " NEW PART
          IF CC_PART-DMSEXTERNALID IS INITIAL OR
             ( NOT LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = CC_PART-DMSEXTERNALID ] ) ).

            " PREPARE NEW ITEM
            ITEM = PREPARE_ITEM(
                                 IS_ITEM       = COND #( WHEN CC_PART-DMSEXTERNALID IS NOT INITIAL AND
                                                              LINE_EXISTS( MO_ORDER->MT_VBAP_DB[ POSNR = CC_PART-DMSEXTERNALID ] )
                                                         THEN MO_ORDER->MT_VBAP_DB[ POSNR = CC_PART-DMSEXTERNALID ] )
                                 JOBNR         = JOB-JOBNR
                                 CC_IDENTIFIER = CC-IDENTIFIER
                                 PART          = CC_PART ).
            APPEND VALUE #( BASE ITEM
                            CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

            PROCESS_ITEM(
              EXPORTING
                IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
              IMPORTING
                ET_ITEM_DETAIL     = MT_VBAP_COM
            ).

          ELSEIF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = CC_PART-DMSEXTERNALID ] ).

            ITEM = MO_ORDER->MT_VBAP_COM[ POSNR = CC_PART-DMSEXTERNALID ].

            IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( CC_PART-ETAG ).
              " UPDATE ITEM WITH OPERATION DATA
              ITEM = PREPARE_ITEM(
                IS_ITEM       = ITEM                 " Structure for Items in Order Processing
                JOBNR         = JOB-JOBNR
                CC_IDENTIFIER = CC-IDENTIFIER
                PART          = CC_PART
              ).
              APPEND VALUE #( BASE ITEM
                              CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

              PROCESS_ITEM(
                EXPORTING
                  IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                  IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                  IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                IMPORTING
                  ET_ITEM_DETAIL     = MT_VBAP_COM
              ).
            ENDIF.

          ENDIF.

        ENDLOOP.

      ENDIF.

    ENDLOOP.
**& --------------------------------------------------------------------------------------------- *
**& --------------------------------------------------------------------------------------------- *
**& --------------------------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD SYNC_ORDER_HEADER.

    DATA: LO_SRS TYPE REF TO /DBE/CL_ORD_SRS_ORDER.

    LO_SRS = NEW #( MO_ORDER ).

    IF LINE_EXISTS( MO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ] ).
      LO_SRS ?= MO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ]-OBJREF.
    ENDIF.

    MO_ORDER->MS_DIALOG_CONTROL-AUTO_SAVE_ANSWER     = '1'.

    " HEADER CHANGES
    IF MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER IS INITIAL                                       OR
       MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER <> GETBYID_RESPONSE_SUCCESS-IDENTIFIER           OR
       MO_ORDER->MS_VBAK_COM-ZZ_JOB_ETAG        < EXTRACT_ETAG( GETBYID_RESPONSE_SUCCESS-ETAG ) OR
       MO_ORDER->MS_VBAK_COM-CUST_WAITING      <> COND #( WHEN GETBYID_RESPONSE_SUCCESS-CUSTOMER-WAITING = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE ).

      " INITIAL FILL HEADER DETAIL
      MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_VBAK_COM

                                            CHGND             = 'U'
                                            SLCTD             = 'X'

                                            ZZ_JOB_IDENTIFIER = GETBYID_RESPONSE_SUCCESS-IDENTIFIER
                                            ZZ_JOB_ETAG       = EXTRACT_ETAG( GETBYID_RESPONSE_SUCCESS-ETAG )
                                            ZZ_JOB_ORIGIN     = GETBYID_RESPONSE_SUCCESS-INITIATOR

*                                            Basic & Maintenance
                                            MILEAGE           = GETBYID_RESPONSE_SUCCESS-BASICANDMAINTENANCEDATA-ODOMETER-VALUE
                                            MILEAGE_UOM       = GETBYID_RESPONSE_SUCCESS-BASICANDMAINTENANCEDATA-ODOMETER-UNIT

*                                            Vehicle Data
                                            LICPL             = GETBYID_RESPONSE_SUCCESS-LICENSEPLATENUMBER
                                            VMODEL            = GETBYID_RESPONSE_SUCCESS-VEHICLE-MODELTYPE
                                            VMODEL_TXT        = GETBYID_RESPONSE_SUCCESS-VEHICLE-SALESDESIGNATION
                                            VHVIN             = GETBYID_RESPONSE_SUCCESS-VEHICLE-VIN

                                            CUST_WAITING      = COND #( WHEN GETBYID_RESPONSE_SUCCESS-CUSTOMER-WAITING = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )

*                                            Customer Data (Currently will not sync from xentry to vss)
      ).
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).
    ENDIF.

    IF GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE IS NOT INITIAL.
*        DATA(VISIT_START)    = CL_ABAP_TSTMP=>UTCLONG2TSTMP( UTCLONG = GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE ).
      IF STRLEN( GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE ) < 20.
        GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE = SHIFT_RIGHT( VAL = GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE PLACES = 1 ).
        GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE = GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE && ':00'.
      ELSE.
        GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE = SHIFT_RIGHT( VAL = GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE PLACES = 1 ).
      ENDIF.

      "If the time zone specified is initial, there is no conversion.
      CONVERT UTCLONG CONV UTCLONG( GETBYID_RESPONSE_SUCCESS-ORDER-ACCEPTANCEDATE )
              INTO DATE DATA(VISIT_START_DATE)
                   TIME DATA(VISIT_START_TIME)
                   TIME ZONE VALUE #( ).


      " INITIAL FILL HEADER DETAIL
      MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_VBAK_COM

                                            CHGND             = 'U'
                                            SLCTD             = 'X'

                                            VISIT_START_DATE  = COND #( WHEN VISIT_START_DATE IS NOT INITIAL THEN VISIT_START_DATE ELSE '00000000' )
                                            VISIT_START_TIME  = COND #( WHEN VISIT_START_TIME IS NOT INITIAL THEN VISIT_START_TIME ELSE '000000'   )

                                            ZZ_JOB_IDENTIFIER = GETBYID_RESPONSE_SUCCESS-IDENTIFIER
                                            ZZ_JOB_ETAG       = EXTRACT_ETAG( GETBYID_RESPONSE_SUCCESS-ETAG )
                                            ZZ_JOB_ORIGIN     = GETBYID_RESPONSE_SUCCESS-INITIATOR
      ).
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).
    ENDIF.

    IF GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE IS NOT INITIAL.

      IF STRLEN( GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE ) < 20.
        GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE = SHIFT_RIGHT( VAL = GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE PLACES = 1 ).
        GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE = GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE && ':00'.
      ELSE.
        GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE = SHIFT_RIGHT( VAL = GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE PLACES = 1 ).
      ENDIF.

      "If the time zone specified is initial, there is no conversion.
      CONVERT UTCLONG CONV UTCLONG( GETBYID_RESPONSE_SUCCESS-ORDER-DELIVERYDATE )
              INTO DATE DATA(VISIT_END_DATE)
                   TIME DATA(VISIT_END_TIME)
                   TIME ZONE VALUE #( ).

      " INITIAL FILL HEADER DETAIL
      MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_VBAK_COM

                                            CHGND             = 'U'
                                            SLCTD             = 'X'

                                            VISIT_END_DATE    = COND #( WHEN VISIT_END_DATE IS NOT INITIAL THEN VISIT_END_DATE ELSE '00000000' )
                                            VISIT_END_TIME    = COND #( WHEN VISIT_END_TIME IS NOT INITIAL THEN VISIT_END_TIME ELSE '000000'   )

                                            ZZ_JOB_IDENTIFIER = GETBYID_RESPONSE_SUCCESS-IDENTIFIER
                                            ZZ_JOB_ETAG       = EXTRACT_ETAG( GETBYID_RESPONSE_SUCCESS-ETAG )
                                            ZZ_JOB_ORIGIN     = GETBYID_RESPONSE_SUCCESS-INITIATOR

      ).
      CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_CHANGE ).
    ENDIF.

  ENDMETHOD.


  METHOD SYNC_ORDER_SM.
*& --------------------------------------------------------------------------------------------- *
*  SERVICE MEASURES WILL BE MAPPED TO SAP AS JOB
*  SERVICE MEASURE PACKAGE WILL NOT BE MAPPED AS A JOB, BUT IT'S ITEMS WILL BE CREATED DIRECTLY
*  AS ITEMS FOR THE SM JOB
*& --------------------------------------------------------------------------------------------- *
*&                             D A T A       D E C L A R A T I O N
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
    DATA: ITEM    TYPE /DBE/S_POS,
          JOB     TYPE /DBE/JOB_COM,
          JOB2SMP TYPE /DBE/JOB_COM.
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
    CLEAR JOB.
    " DELETE/REJECT SERVICE MEASURE JOBS
    MO_ORDER->EXT_SLCTD_RESET_ALL( EXPORTING IV_TABNAME = 'MT_JOB_COM' ).
    LOOP AT MO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000' AND JOB_TYPE IN MR_SM_JOB_TYPE AND ZZ_SM_SELECTED = ABAP_TRUE.

      CASE JOB-ZZ_SP_SELECTED.
        WHEN ABAP_FALSE.
          IF LINE_EXISTS( GETBYID_RESPONSE_SUCCESS-SERVICEMEASURES[ DMSEXTERNALID = JOB-JOBNR ] ).
            DATA(SM) = GETBYID_RESPONSE_SUCCESS-SERVICEMEASURES[ DMSEXTERNALID = JOB-JOBNR ].

            CHECK JOB-ZZ_CC_IDENTIFIER <> SM-IDENTIFIER.

            CASE SM-STATE.
              WHEN 'PLANNED'.       " IF SM WAS REJECTED BUT THEN RETURNED TO PLANNED THEN WE NEED TO UNREJECT

                IF JOB-ZZ_SM_STATE <> MO_ORDER->MT_JOB_DB[ JOBNR = SM-DMSEXTERNALID ]-ZZ_SM_STATE.
                  " UNREJECT SERVICE MEASURE IF IT EXISTS
                  APPEND VALUE #( BASE JOB
                                  CHGND     = 'U'
                                  SLCTD     = 'X'
                                  SLCTD_EXT = 'X'
                                  ABGRU     = ' '
                                  REJECTED  = ' '
                                  FOLLOW_UP = SY-DATUM
                                ) TO MT_JOB_DETAIL_UPD.

                  PROCESS_JOB(
                    EXPORTING
                      IV_JOB_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_UNREJECT
                      IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
                      IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
                      IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
                    IMPORTING
                      ET_JOB_DETAIL     = MT_JOB_COM
                  ).
                ENDIF.

              WHEN 'REJECTED'.      " JOB REJECT

                IF JOB-REJECTED = ABAP_FALSE.
                  " REJECT SERVICE MEASURE IF IT EXISTS
                  APPEND VALUE #( BASE JOB
                                  CHGND       = 'U'
                                  SLCTD       = 'X'
                                  SLCTD_EXT   = 'X'
                                  ABGRU       = '00'
                                  REJECTED    = 'X'
                                  ZZ_SM_STATE = 'REJECTED'
                                ) TO MT_JOB_DETAIL_UPD.

                  PROCESS_JOB(
                    EXPORTING
                      IV_JOB_EVENT      = /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_REJECT
                      IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
                      IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
                      IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
                    IMPORTING
                      ET_JOB_DETAIL     = MT_JOB_COM
                  ).
                ENDIF.

              WHEN 'DELETED'.       " JOB DELETE
            ENDCASE.
          ENDIF.
        WHEN ABAP_TRUE.

      ENDCASE.

    ENDLOOP.
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
    LOOP AT GETBYID_RESPONSE_SUCCESS-SERVICEMEASURES INTO SM.

      " NEW SERVICE MEASURE
      IF SM-DMSEXTERNALID IS INITIAL OR
         ( NOT LINE_EXISTS( MO_ORDER->MT_JOB_COM[ JOBNR = SM-DMSEXTERNALID ] ) ).

        " IN THIS CASE, SM AND ALL IT'S ITEMS (PARTS/OPERATIONS) ARE NEW ADDITIONS TO THE VSS ORDER
        JOB = PREPARE_JOB_FROM_SM( SM = SM ).
        APPEND JOB TO MT_JOB_DETAIL_INS.

        PROCESS_JOB(
          EXPORTING
            IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
            IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
            IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
          IMPORTING
            ET_JOB_DETAIL     = MT_JOB_COM
        ).

        " NEW OPERATION
        LOOP AT SM-OPERATIONS INTO DATA(SM_OPERATION).
          CLEAR ITEM.
          " PREPARE NEW ITEM
          ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                               CC_IDENTIFIER = SM-IDENTIFIER
                               OPERATION     = SM_OPERATION ).
          APPEND VALUE #( BASE ITEM
                          CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

          PROCESS_ITEM(
            EXPORTING
              IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
              IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
              IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
            IMPORTING
              ET_ITEM_DETAIL     = MT_VBAP_COM
          ).
        ENDLOOP.

        " NEW PART
        LOOP AT SM-PARTS INTO DATA(SM_PART).
          CLEAR ITEM.
          " PREPARE NEW ITEM
          ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                               CC_IDENTIFIER = SM-IDENTIFIER
                               PART          = SM_PART ).
          APPEND VALUE #( BASE ITEM
                          CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

          PROCESS_ITEM(
            EXPORTING
              IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
              IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
              IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
            IMPORTING
              ET_ITEM_DETAIL     = MT_VBAP_COM
          ).
        ENDLOOP.

        CONTINUE.
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
        " UPDATE SERVICE MEASURE
      ELSEIF LINE_EXISTS( MO_ORDER->MT_JOB_COM[ JOBNR = SM-DMSEXTERNALID REJECTED = SPACE ] ).

        JOB = MO_ORDER->MT_JOB_COM[ JOBNR = SM-DMSEXTERNALID REJECTED = SPACE ].

        IF JOB-ZZ_CC_ETAG <> EXTRACT_ETAG( SM-ETAG ).
          JOB = PREPARE_JOB_FROM_SM( JOB = JOB SM = SM ).

          APPEND JOB TO MT_JOB_DETAIL_UPD.

          PROCESS_JOB(
            EXPORTING
              IT_JOB_DETAIL_INS = MT_JOB_DETAIL_INS
              IT_JOB_DETAIL_UPD = MT_JOB_DETAIL_UPD
              IT_JOB_DETAIL_DEL = MT_JOB_DETAIL_DEL
            IMPORTING
              ET_JOB_DETAIL     = MT_JOB_COM
          ).
        ENDIF.


        LOOP AT MO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
          CASE ITEM-ITCAT.
            WHEN 'P001' OR 'P008'.
              IF NOT LINE_EXISTS( SM-OPERATIONS[ DMSEXTERNALID = ITEM-POSNR ] ).


                IF MO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'TIMEBOOK_CONFIRM'                  " Status ID in Order Control
                                                     IV_POSNR  = ITEM-POSNR                          " Item Number of the SD Document
                                                   ) <> 'C'.
                  APPEND VALUE #( BASE ITEM
                                  CHGND  = 'D' ) TO MT_ITEM_DETAIL_DEL.

                  PROCESS_ITEM(
                    EXPORTING
                      IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                      IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                      IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                    IMPORTING
                      ET_ITEM_DETAIL     = MT_VBAP_COM
                  ).


                ELSE.

                  " RESTORE THE OPERATION BACK INTO XJS
                  MO_XJS_OPERATION->CREATE_OPERATIONS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                      SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                      REQUEST_BODY     = ZCL_XJS_OPERATIONS=>CREATE_ITEMS2OPERATIONS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER )
                      IT_PARAMETERS    = VALUE #(
                                                  ( NAME = 'serviceMeasureIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                      )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(CRTE_OPER_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(CRTE_OPER_RESPONSE_ERROR)
                  ).
                  IF CRTE_OPER_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    ITEM = VALUE #( BASE ITEM

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER   = JOB-ZZ_CC_IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-IDENTIFIER
                                    ZZ_ITEM_ETAG       = EXTRACT_ETAG( CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ETAG )
                                    ZZ_ITEM_ORIGIN     = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN = CRTE_OPER_RESPONSE_SUCCESS-OPERATIONS[ 1 ]-DMSORIGIN
                    ).
                    APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM
                                    CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

                    PROCESS_ITEM(
                      EXPORTING
                        IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                        IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                        IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                      IMPORTING
                        ET_ITEM_DETAIL     = MT_VBAP_COM
                    ).
                  ELSE.
                  ENDIF.
                ENDIF.

              ENDIF.
            WHEN 'P002' OR 'P009'.
              IF NOT LINE_EXISTS( SM-PARTS[ DMSEXTERNALID = ITEM-POSNR ] ).

                IF MO_ORDER->MO_STATUS->GET_ITEM_DB( IV_ACTION = 'GDSMVT_CREATE'                     " Status ID in Order Control
                                                     IV_POSNR  = ITEM-POSNR                        " Item Number of the SD Document
                                                   ) <> 'C'.
                  APPEND VALUE #( BASE ITEM
                                  CHGND  = 'D' ) TO MT_ITEM_DETAIL_DEL.

                  PROCESS_ITEM(
                    EXPORTING
                      IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                      IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                      IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                    IMPORTING
                      ET_ITEM_DETAIL     = MT_VBAP_COM
                  ).

                ELSE.

                  " RESTORE THE PART BACK INTO XJS
                  MO_XJS_PART->CREATE_PARTS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS   " Company Code
                      SERVER           = MS_SYSTEM_MAP-SERVER  " Server
                      REQUEST_BODY     = ZCL_XJS_PARTS=>CREATE_ITEMS2PARTS( JOBNR = ITEM-JOBS POSNR = ITEM-POSNR ORDER = MO_ORDER )
                      IT_PARAMETERS    = VALUE #(
                                                  ( NAME = 'serviceMeasureIdentifier' VALUE = JOB-ZZ_CC_IDENTIFIER )
                      )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(CRTE_PART_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(CRTE_PART_RESPONSE_ERROR)
                  ).
                  IF CRTE_PART_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_ITEM_DETAIL.
                    ITEM = VALUE #( BASE ITEM

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = JOB-ZZ_CC_IDENTIFIER
                                    ZZ_ITEM_IDENTIFIER  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-IDENTIFIER
                                    ZZ_ITEM_ETAG        = EXTRACT_ETAG( CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ETAG )
                                    ZZ_ITEM_ORIGIN      = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-ORIGIN
                                    ZZ_ITEM_DMS_ORIGIN  = CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-DMSORIGIN
                                    ZZ_ITEM_IS_CRITICAL = COND #( WHEN CRTE_PART_RESPONSE_SUCCESS-PARTS[ 1 ]-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )
                    ).

                    APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                    APPEND VALUE #( BASE ITEM
                                    CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

                    PROCESS_ITEM(
                      EXPORTING
                        IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                        IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                        IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                      IMPORTING
                        ET_ITEM_DETAIL     = MT_VBAP_COM
                    ).
                  ELSE.
                  ENDIF.
                ENDIF.

              ENDIF.
            WHEN OTHERS.
          ENDCASE.
        ENDLOOP.

        LOOP AT SM-OPERATIONS INTO SM_OPERATION.
          CLEAR ITEM.
          " NEW OPERATION
          IF SM_OPERATION-DMSEXTERNALID IS INITIAL OR
             ( NOT LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = SM_OPERATION-DMSEXTERNALID ] ) ).

            " PREPARE NEW ITEM
            ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                                 CC_IDENTIFIER = SM-IDENTIFIER
                                 OPERATION     = SM_OPERATION ).
            APPEND VALUE #( BASE ITEM
                            CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

            PROCESS_ITEM(
              EXPORTING
                IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
              IMPORTING
                ET_ITEM_DETAIL     = MT_VBAP_COM
            ).

            PROCESS_ITEM(
              EXPORTING
                IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
              IMPORTING
                ET_ITEM_DETAIL     = MT_VBAP_COM
            ).

          ELSEIF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = SM_OPERATION-DMSEXTERNALID ] ).

            ITEM = MO_ORDER->MT_VBAP_COM[ POSNR = SM_OPERATION-DMSEXTERNALID ].

            IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( SM_OPERATION-ETAG ).
              " UPDATE ITEM WITH OPERATION DATA
              ITEM = PREPARE_ITEM(
                IS_ITEM       = ITEM                 " Structure for Items in Order Processing
                JOBNR         = JOB-JOBNR
                CC_IDENTIFIER = SM-IDENTIFIER
                OPERATION     = SM_OPERATION
              ).
              APPEND VALUE #( BASE ITEM
                              CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

              PROCESS_ITEM(
                EXPORTING
                  IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                  IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                  IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                IMPORTING
                  ET_ITEM_DETAIL     = MT_VBAP_COM
              ).
            ENDIF.

          ENDIF.

        ENDLOOP.


        LOOP AT SM-PARTS INTO SM_PART.
          CLEAR ITEM.
          " NEW PART
          IF SM_PART-DMSEXTERNALID IS INITIAL OR
             ( NOT LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = SM_PART-DMSEXTERNALID ] ) ).

            " PREPARE NEW ITEM
            ITEM = PREPARE_ITEM( JOBNR         = JOB-JOBNR
                                 CC_IDENTIFIER = SM-IDENTIFIER
                                 PART          = SM_PART ).
            APPEND VALUE #( BASE ITEM
                            CHGND  = 'I' ) TO MT_ITEM_DETAIL_INS.

            PROCESS_ITEM(
              EXPORTING
                IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
              IMPORTING
                ET_ITEM_DETAIL     = MT_VBAP_COM
            ).

          ELSEIF LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ POSNR = SM_PART-DMSEXTERNALID ] ).

            ITEM = MO_ORDER->MT_VBAP_COM[ POSNR = SM_PART-DMSEXTERNALID ].

            IF ITEM-ZZ_ITEM_ETAG <> EXTRACT_ETAG( SM_PART-ETAG ).
              " UPDATE ITEM WITH OPERATION DATA
              ITEM = PREPARE_ITEM(
                IS_ITEM       = ITEM                 " Structure for Items in Order Processing
                JOBNR         = JOB-JOBNR
                CC_IDENTIFIER = SM-IDENTIFIER
                PART          = SM_PART
              ).
              APPEND VALUE #( BASE ITEM
                              CHGND  = 'U' ) TO MT_ITEM_DETAIL_UPD.

              PROCESS_ITEM(
                EXPORTING
                  IT_ITEM_DETAIL_INS = MT_ITEM_DETAIL_INS
                  IT_ITEM_DETAIL_UPD = MT_ITEM_DETAIL_UPD
                  IT_ITEM_DETAIL_DEL = MT_ITEM_DETAIL_DEL
                IMPORTING
                  ET_ITEM_DETAIL     = MT_VBAP_COM
              ).
            ENDIF.

          ENDIF.

        ENDLOOP.

      ENDIF.

    ENDLOOP.
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
*& --------------------------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD UPDATE_LTEXT.

    DATA: LO_CL_ORD_TEXT   TYPE REF TO /DBE/CL_ORD_TEXT,
          LS_ORD_LTEXT_COM TYPE        /DBE/LT_LTEXT_COM,
          LV_DUMMY         TYPE C.

    CHECK IT_LTEXT_COM IS NOT INITIAL.

    IF LO_CL_ORD_TEXT IS NOT BOUND.
      LO_CL_ORD_TEXT ?= MO_ORDER->OBJECT_GET(
        IV_CLASSNAME = /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME
        IV_KEY       = /DBE/CL_ORD_TEXT=>CV_OBJECT_KEY
      ).
      IF LO_CL_ORD_TEXT IS NOT BOUND.
        MESSAGE E030(/DBE/OE) WITH /DBE/CL_ORD_TEXT=>CV_OBJECT_NAME INTO LV_DUMMY.
        /DBME/CX_CMA_APP_ERROR=>RAISE_SY_MSG( ).
      ENDIF.
    ENDIF.

    LOOP AT IT_LTEXT_COM INTO LS_ORD_LTEXT_COM.
*     set the detail attribute of the class
      LO_CL_ORD_TEXT->SET_DATA( IS_LTEXT_COM = LS_ORD_LTEXT_COM ).

      IF LO_CL_ORD_TEXT->MS_LTEXT_DETAIL IS NOT INITIAL.
        LO_CL_ORD_TEXT->UPDATE_TEXT( EXCEPTIONS ERROR_TEXT_UPDATE = 1 ).
        IF SY-SUBRC NE 0.
          /DBME/CX_CMA_APP_ERROR=>RAISE_SY_MSG( ).
        ENDIF.
      ENDIF.
    ENDLOOP.

  ENDMETHOD.


  METHOD ROLLBACK.

    DATA LT_BAPIRET TYPE BAPIRET2_T.

    MO_ORDER->MS_DIALOG_CONTROL-NO_COMMIT           = 'X'.
    MO_ORDER->MS_OE_CONTROL-NO_COMMIT               = 'X'.
    IF MO_ORDER->MO_WRAPPER IS BOUND.
      MO_ORDER->MO_WRAPPER->MS_OE_CONTROL-NO_COMMIT = 'X'.
      MO_ORDER->MO_WRAPPER->MS_OE_CONTROL-ACTION    = MO_ORDER->MS_OE_CONTROL-ACTION.
    ENDIF.

    LT_BAPIRET[] = MO_ORDER->BAL_EXPORT( ).
    MESSAGE 'Save was aborted' TYPE 'W' DISPLAY LIKE 'E'.

  ENDMETHOD.


  METHOD CLASS_CONSTRUCTOR.
  ENDMETHOD.


  METHOD GET_NEXT_JOBNR .

  ENDMETHOD.                    "get_next_jobnr


  METHOD PREPARE_JOB_FROM_SM.

    IF PARENT_JOBNR IS NOT INITIAL.
      DATA(SM_JOB) = MO_ORDER->MT_JOB_COM[ JOBNR = PARENT_JOBNR ].
    ENDIF.

    IF JOB IS NOT INITIAL.

      RS_RESULT = VALUE #( LET DESCRIPTION = XCO_CP=>STRING( SM-DESCRIPTION )
                               DMGCODE     = XCO_CP=>STRING( SM-CODEWORD )
                               DMGTEXT     = XCO_CP=>STRING( SM-DESCRIPTIONWITHCODEWORD )
                               SMP_DESC    = XCO_CP=>STRING( SMP-DESCRIPTION )
                           IN

                           BASE JOB

                           VBELN            = MO_ORDER->MS_VBAK_COM-VBELN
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
                                                      WHEN SM  IS NOT INITIAL THEN EXTRACT_ETAG( SM-ETAG )
                                                    )

                           Z_WTY_TYPE       = COND #( WHEN SM-DAMAGEKEYCODE     IS NOT INITIAL THEN DMGCODE->FROM( 1 )->TO( 2 )->VALUE )
                           Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
*                           Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
                           Z_DMG_TEXT       = DMGTEXT->FROM( 1 )->TO( 100 )->VALUE

                           Z_RPLCD_PART     = 'DUMMY'
                           Z_RPLCD_DT       = SY-DATUM
                           Z_RPLCD_BY       = SY-UNAME
                           Z_RPLCD_MIL      = MO_ORDER->MS_VBAK_COM-MILEAGE
                           Z_RPLCD_UOM      = MO_ORDER->MS_VBAK_COM-MILEAGE_UOM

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

                           VBELN            = MO_ORDER->MS_VBAK_COM-VBELN
                           JOBNR            = COND #( WHEN SM-DMSEXTERNALID IS NOT INITIAL THEN SM-DMSEXTERNALID ELSE MO_ORDER->GET_NEXT_JOBNR( ) )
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
                                                      WHEN SM  IS NOT INITIAL THEN EXTRACT_ETAG( SM-ETAG )
                                                    )

                           Z_WTY_TYPE       = COND #( WHEN SM-DAMAGEKEYCODE     IS NOT INITIAL THEN DMGCODE->FROM( 1 )->TO( 2 )->VALUE )
                           Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
*                           Z_DMG_CODE       = COND #( WHEN SM-DAMAGEKEYCODESCA7 IS NOT INITIAL THEN SM-DAMAGEKEYCODESCA7 )
                           Z_DMG_TEXT       = DMGTEXT->FROM( 1 )->TO( 100 )->VALUE

                           Z_RPLCD_PART     = 'DUMMY'
                           Z_RPLCD_DT       = SY-DATUM
                           Z_RPLCD_BY       = SY-UNAME
                           Z_RPLCD_MIL      = MO_ORDER->MS_VBAK_COM-MILEAGE
                           Z_RPLCD_UOM      = MO_ORDER->MS_VBAK_COM-MILEAGE_UOM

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

  ENDMETHOD.


  METHOD UPDATE_ORDER_CC.

    DATA: LT_CC TYPE ZXJST_TT_CC_REQ,
          LS_CC TYPE ZXJST_T_CC_REQ,

          JOB   TYPE /DBE/JOB_COM,
          ITEM  TYPE /DBE/VBAP_COM.

    CLEAR: LT_CC, LS_CC, JOB, ITEM.

    LOOP AT MO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000' AND JOB_TYPE IN MR_CC_JOB_TYPE AND ZZ_SM_SELECTED = ABAP_FALSE.
      CASE JOB-CHGND.
        WHEN ' '. " NO CHANGE

          CASE JOB-ZZ_SP_SELECTED.
            WHEN ABAP_FALSE.
              IF LINE_EXISTS( GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
                DATA(CC) = GETBYID_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].
                IF JOB-ZZ_CC_ETAG <> EXTRACT_ETAG( CC-ETAG ).
                  MO_XJS_CC->UPDATE_CC(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                      SERVER           = MS_SYSTEM_MAP-SERVER
                      IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                      REQUEST_BODY     = ZCL_XJS_CUSTOMER_CONCERNS=>UPDATE_JOB2CC( JOB = JOB )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(UPDT_CC_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(UPDT_CC_RESPONSE_ERROR)
                  ).
                  IF UPDT_CC_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_JOB_DETAIL.
                    APPEND VALUE #( BASE JOB

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = UPDT_CC_RESPONSE_SUCCESS-IDENTIFIER
                                    ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_CC_RESPONSE_SUCCESS-ETAG )
                                    ZZ_CC_ORIGIN        = UPDT_CC_RESPONSE_SUCCESS-ORIGIN
                    ) TO MO_ORDER->MT_JOB_DETAIL.
                    MO_ORDER->JOB_CHANGE( ).
                  ELSE.
                    " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                    ROLLBACK( ERROR_RESPONSE = UPDT_CC_RESPONSE_ERROR ).
                  ENDIF.
                ENDIF.
              ENDIF.
            WHEN ABAP_TRUE.
          ENDCASE.


        WHEN 'I'. " INSERT

          " DO NOT PROCESS REJECTED JOBS
          CHECK JOB-REJECTED = ' '.

          IF LINE_EXISTS( MT_JOB_COM[ JOBNR = JOB-JOBNR ] ).

            IF ( JOB <> MT_JOB_COM[ JOBNR = JOB-JOBNR ] AND JOB-ZZ_CC_IDENTIFIER IS NOT INITIAL ).

              CASE JOB-ZZ_SP_SELECTED.
                WHEN ABAP_FALSE.
                  " Inserted Job at the moment of sync was changed, update corresponding XJS CC
                  MO_XJS_CC->UPDATE_CC(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                      SERVER           = MS_SYSTEM_MAP-SERVER
                      IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                      REQUEST_BODY     = ZCL_XJS_CUSTOMER_CONCERNS=>UPDATE_JOB2CC( JOB = JOB )
                    IMPORTING
                      RESPONSE_SUCCESS = UPDT_CC_RESPONSE_SUCCESS
                      RESPONSE_ERROR   = UPDT_CC_RESPONSE_ERROR
                  ).
                  IF UPDT_CC_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_JOB_DETAIL.
                    APPEND VALUE #( BASE JOB

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = UPDT_CC_RESPONSE_SUCCESS-IDENTIFIER
                                    ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_CC_RESPONSE_SUCCESS-ETAG )
                                    ZZ_CC_ORIGIN        = UPDT_CC_RESPONSE_SUCCESS-ORIGIN
                    ) TO MO_ORDER->MT_JOB_DETAIL.
                    MO_ORDER->JOB_CHANGE( ).
                  ELSE.
                    " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                    ROLLBACK( ERROR_RESPONSE = UPDT_CC_RESPONSE_ERROR ).
                  ENDIF.
                WHEN ABAP_TRUE.
              ENDCASE.

            ENDIF.
          ELSE.
            LS_CC = ZCL_XJS_CUSTOMER_CONCERNS=>CREATE_JOB2CC( JOBNR = JOB-JOBNR ORDER = MO_ORDER WITH_PARTS_OPERATIONS = ABAP_TRUE ).
            APPEND LS_CC TO LT_CC.
          ENDIF.

        WHEN 'U'. " UPDATE

          CASE JOB-ZZ_SP_SELECTED.
            WHEN ABAP_FALSE.
              " Case Scenarios At Job Update:
              " ----------------------------------------------
              " 1. Job is rejected --> Reject Corresponding CC in XJS Job and Update SAP Job's CC Details
*             " 1. Job is rejected --> Delete Corresponding CC in XJS Job and clear SAP Job's CC Details

              " 2. Job is Unrejected --> Accept To Open CC with Job Details
*             " 2. Job is Unrejected --> Rebuild CC with Job Details

              " 3. Job is changed within normal conditions --> update corresponding CC and Update SAP Job XJS Details

              IF JOB-REJECTED = ABAP_TRUE.


                " 1. Job is rejected --> Reject Corresponding CC in XJS Job and Update SAP Job's CC Details
                MO_XJS_CC->REJECT_TO_OPEN_CC(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                    SERVER           = MS_SYSTEM_MAP-SERVER
                    IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                    REQUEST_BODY     = VALUE #(
                                                LAST_STATUS_ORIGIN  = JOB-ZZ_CC_ORIGIN
                                                LAST_STATUS_COMMENT = 'Rejected from SAP'
                    )
                  IMPORTING
                    RESPONSE_SUCCESS = DATA(REJECT_CC_RESPONSE_SUCCESS)
                    RESPONSE_ERROR   = DATA(REJECT_CC_RESPONSE_ERROR)
                ).
                IF REJECT_CC_RESPONSE_SUCCESS IS NOT INITIAL.
                  " CLEAR XENTRY DETAILS FROM REJECTED JOB
                  REFRESH MO_ORDER->MT_JOB_DETAIL.
                  APPEND VALUE #(
                                  BASE JOB

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER     = REJECT_CC_RESPONSE_SUCCESS-IDENTIFIER
                                  ZZ_CC_ETAG           = EXTRACT_ETAG( REJECT_CC_RESPONSE_SUCCESS-ETAG )
                                  ZZ_CC_ORIGIN         = REJECT_CC_RESPONSE_SUCCESS-ORIGIN
                  ) TO MO_ORDER->MT_JOB_DETAIL.
                  MO_ORDER->JOB_CHANGE( ). " WE RAISE THIS METHOD INSTEAD OF RAISE JOB CHANGE EVENT, AS WE DON'T WANT TO RETRIGGER ANOTHER UPDATE
                ELSE.
                  " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                  ROLLBACK( ERROR_RESPONSE = REJECT_CC_RESPONSE_ERROR ).
                ENDIF.

              ELSEIF JOB-REJECTED = ABAP_FALSE AND MO_ORDER->MT_JOB_DB[ JOBNR = JOB-JOBNR ]-REJECTED = ABAP_TRUE .

                " 2. Job is Unrejected --> Accept To Open CC with Job Details
                MO_XJS_RCC->ACCEPT_TO_OPEN_RCC(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                    SERVER           = MS_SYSTEM_MAP-SERVER
                    IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                    ETAG             = CONV STRING( |"{ JOB-ZZ_CC_ETAG }"| )
                    REQUEST_BODY     = VALUE #(
                                                LAST_STATUS_ORIGIN  = JOB-ZZ_CC_ORIGIN
                                                LAST_STATUS_COMMENT = 'Accepted from SAP'
                    )
                  IMPORTING
                    RESPONSE_SUCCESS = DATA(ACCEPT_CC_RESPONSE_SUCCESS)
                    RESPONSE_ERROR   = DATA(ACCEPT_CC_RESPONSE_ERROR)
                ).
                IF ACCEPT_CC_RESPONSE_SUCCESS IS NOT INITIAL.
                  " CLEAR XENTRY DETAILS FROM REJECTED JOB
                  REFRESH MO_ORDER->MT_JOB_DETAIL.
                  APPEND VALUE #(
                                  BASE JOB

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER     = ACCEPT_CC_RESPONSE_SUCCESS-IDENTIFIER
                                  ZZ_CC_ETAG           = EXTRACT_ETAG( ACCEPT_CC_RESPONSE_SUCCESS-ETAG )
                                  ZZ_CC_ORIGIN         = ACCEPT_CC_RESPONSE_SUCCESS-ORIGIN
                  ) TO MO_ORDER->MT_JOB_DETAIL.
                  MO_ORDER->JOB_CHANGE( ). " WE RAISE THIS METHOD INSTEAD OF RAISE JOB CHANGE EVENT, AS WE DON'T WANT TO RETRIGGER ANOTHER UPDATE
                ELSE.
                  " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                  ROLLBACK( ERROR_RESPONSE = ACCEPT_CC_RESPONSE_ERROR ).
                ENDIF.

              ELSE.

                " Case 3. Job is changed within normal conditions --> update corresponding CC and Update SAP Job XJS Details
                MO_XJS_CC->UPDATE_CC(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                    SERVER           = MS_SYSTEM_MAP-SERVER
                    IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                    REQUEST_BODY     = ZCL_XJS_CUSTOMER_CONCERNS=>UPDATE_JOB2CC( JOB = JOB )
                  IMPORTING
                    RESPONSE_SUCCESS = UPDT_CC_RESPONSE_SUCCESS
                    RESPONSE_ERROR   = UPDT_CC_RESPONSE_ERROR
                ).
                IF UPDT_CC_RESPONSE_SUCCESS IS NOT INITIAL.
                  REFRESH MO_ORDER->MT_JOB_DETAIL.
                  APPEND VALUE #( BASE JOB

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER    = UPDT_CC_RESPONSE_SUCCESS-IDENTIFIER
                                  ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_CC_RESPONSE_SUCCESS-ETAG )
                                  ZZ_CC_ORIGIN        = UPDT_CC_RESPONSE_SUCCESS-ORIGIN
                  ) TO MO_ORDER->MT_JOB_DETAIL.
                  MO_ORDER->JOB_CHANGE( ).
                ELSE.
                  " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                  ROLLBACK( ERROR_RESPONSE = UPDT_CC_RESPONSE_ERROR ).
                ENDIF.
              ENDIF.

            WHEN ABAP_TRUE.
          ENDCASE.

      ENDCASE.
    ENDLOOP.

    IF LT_CC IS NOT INITIAL.
      MO_XJS_CC->CREATE_CC(
        EXPORTING
          COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
          SERVER           = MS_SYSTEM_MAP-SERVER
          REQUEST_BODY     = LT_CC
          IT_PARAMETERS    = VALUE #(
                                      (  NAME = 'jobIdentifier' VALUE = MO_ORDER->MS_VBAK_COM-ZZ_JOB_IDENTIFIER )                 " table for name value pairs
                                    )
        IMPORTING
          RESPONSE_SUCCESS = DATA(CREATE_CC_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(CREATE_CC_RESPONSE_ERROR)
      ).
      IF CREATE_CC_RESPONSE_SUCCESS IS NOT INITIAL.
        LOOP AT MO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000' AND REJECTED = SPACE.
          IF LINE_EXISTS( CREATE_CC_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ] ).
            DATA(CREATED_CC) = CREATE_CC_RESPONSE_SUCCESS-CUSTOMERCONCERNS[ DMSEXTERNALID = JOB-JOBNR ].
            REFRESH MO_ORDER->MT_JOB_DETAIL.
            APPEND VALUE #( BASE JOB
                            CHGND               = 'U'
                            SLCTD               = 'X'
                            SLCTD_EXT           = 'X'
                            ZZ_CC_IDENTIFIER    = CREATED_CC-IDENTIFIER
                            ZZ_CC_ETAG          = EXTRACT_ETAG( CREATED_CC-ETAG )
                            ZZ_CC_ORIGIN        = CREATED_CC-ORIGIN
                            ZZ_CC_TYPE          = COND #(
                                                          WHEN CREATED_CC-TYPE = 'UNASSIGNED'       THEN '1'
                                                          WHEN CREATED_CC-TYPE = 'MAINTENANCE'      THEN '2'
                                                          WHEN CREATED_CC-TYPE = 'COMPLAINT'        THEN '3'
                                                          WHEN CREATED_CC-TYPE = 'CUSTOMER_REQUEST' THEN '4'
                                                        )
                            ZZ_SM_SELECTED      = ''
                            ZZ_TERMINATION_DATE = ''
                            ZZ_RETENTION_TIME   = ''
            ) TO MO_ORDER->MT_JOB_DETAIL.
            MO_ORDER->JOB_CHANGE( ).

            LOOP AT MO_ORDER->MT_VBAP_COM INTO DATA(JOB_ITEM) WHERE JOBS = JOB-JOBNR AND ITCANC = SPACE.
              LOOP AT CREATED_CC-OPERATIONS INTO DATA(CC_OPERATION).
                IF LINE_EXISTS( CREATED_CC-OPERATIONS[ DMSEXTERNALID = JOB-JOBNR OPERATIONNUMBERSHORT = JOB_ITEM-ITOBJID ] ).
                  REFRESH MO_ORDER->MT_ITEM_DETAIL.
                  APPEND VALUE #( BASE JOB_ITEM
                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'
                                  ZZ_CC_IDENTIFIER    = CREATED_CC-IDENTIFIER
                                  ZZ_ITEM_IDENTIFIER  = CC_OPERATION-IDENTIFIER
                                  ZZ_ITEM_ETAG        = EXTRACT_ETAG( CC_OPERATION-ETAG )
                                  ZZ_ITEM_ORIGIN      = CC_OPERATION-ORIGIN
                                  ZZ_ITEM_DMS_ORIGIN  = CC_OPERATION-DMSORIGIN
                  ) TO MO_ORDER->MT_ITEM_DETAIL.
                  MO_ORDER->ITEM_CHANGE( ).
                ENDIF.
              ENDLOOP.

              LOOP AT CREATED_CC-PARTS INTO DATA(CC_PART).
                IF LINE_EXISTS( CREATED_CC-PARTS[ DMSEXTERNALID = JOB-JOBNR PARTNUMBER = JOB_ITEM-ITOBJID ] ).
                  REFRESH MO_ORDER->MT_ITEM_DETAIL.
                  APPEND VALUE #( BASE JOB_ITEM
                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'
                                  ZZ_CC_IDENTIFIER    = CREATED_CC-IDENTIFIER
                                  ZZ_ITEM_IDENTIFIER  = CC_PART-IDENTIFIER
                                  ZZ_ITEM_ETAG        = EXTRACT_ETAG( CC_PART-ETAG )
                                  ZZ_ITEM_ORIGIN      = CC_PART-ORIGIN
                                  ZZ_ITEM_DMS_ORIGIN  = CC_PART-DMSORIGIN
                                  ZZ_ITEM_IS_CRITICAL = COND #( WHEN CC_PART-CRITICAL = 'true' THEN ABAP_TRUE ELSE ABAP_FALSE )
                  ) TO MO_ORDER->MT_ITEM_DETAIL.
                  MO_ORDER->ITEM_CHANGE( ).
                ENDIF.
              ENDLOOP.
            ENDLOOP.
          ENDIF.
        ENDLOOP.
      ELSE.
        " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
        ROLLBACK( ERROR_RESPONSE = CREATE_CC_RESPONSE_ERROR ).
      ENDIF.
    ENDIF.

    LOOP AT MO_ORDER->MT_JOB_DB INTO JOB WHERE JOBNR <> '000000' AND CHGND = 'D' AND JOB_TYPE IN MR_CC_JOB_TYPE.

      CASE JOB-ZZ_SP_SELECTED.
        WHEN ABAP_FALSE.
          " NO CORRESPONDING JOB FOUND FOR THE CC, THEN PEFORM DELETE ON THE CC
          MO_XJS_CC->DELETE_CC(
            EXPORTING
              COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
              SERVER           = MS_SYSTEM_MAP-SERVER
              IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
            IMPORTING
              RESPONSE_SUCCESS = DATA(DELETE_CC_RESPONSE_SUCCESS)
              RESPONSE_ERROR   = DATA(DELETE_CC_RESPONSE_ERROR)
          ).
          IF DELETE_CC_RESPONSE_ERROR IS NOT INITIAL.
          " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
*          ROLLBACK( ERROR_RESPONSE = DELETE_CC_RESPONSE_ERROR ).
          ENDIF.

        WHEN ABAP_TRUE.
          " NO CORRESPONDING JOB FOUND FOR THE SERVICE, THEN PEFORM DELETE ON THE CC
          MO_XJS_SP->DELETE_SERVICE_PACKAGE(
            EXPORTING
              COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
              SERVER           = MS_SYSTEM_MAP-SERVER
              IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
            IMPORTING
              RESPONSE_SUCCESS = DATA(DELETE_SP_RESPONSE_SUCCESS)
              RESPONSE_ERROR   = DATA(DELETE_SP_RESPONSE_ERROR)
          ).
          IF DELETE_SP_RESPONSE_ERROR IS NOT INITIAL.
            " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
*        ROLLBACK( ERROR_RESPONSE = DELETE_CC_RESPONSE_ERROR ).
          ENDIF.

        WHEN OTHERS.
      ENDCASE.
    ENDLOOP.

  ENDMETHOD.


  METHOD UPDATE_ORDER_SM.

*   CURRENTLY NO CREATION / DELETION IS SUPPORTED FOR SERVICE MEASURES OR SERVICE MEASURE PACKAGES
*   HOWEVER IT IS POSSIBLE THAT BUSINSS WHILL CHANGE THE SERVICE MEASURE PACKAGE ON THE SERVICE MEASURE
    DATA: JOB  TYPE /DBE/JOB_COM,
          ITEM TYPE /DBE/VBAP_COM.

    CLEAR: JOB, ITEM.

    LOOP AT MO_ORDER->MT_JOB_COM INTO JOB WHERE JOBNR <> '000000' AND JOB_TYPE IN MR_SM_JOB_TYPE AND ZZ_SM_SELECTED = ABAP_TRUE.
      CASE JOB-CHGND.
        WHEN ' '. " NO CHANGE
        WHEN 'I'. " INSERT

          " DO NOT PROCESS REJECTED JOBS
          CHECK JOB-REJECTED = ABAP_FALSE.

          IF LINE_EXISTS( MT_JOB_COM[ JOBNR = JOB-JOBNR ] ) OR ( IS_RFC_CALL = ABAP_TRUE ).

            IF JOB <> MT_JOB_COM[ JOBNR = JOB-JOBNR ] OR ( IS_RFC_CALL = ABAP_TRUE AND ( JOB <> MO_ORDER->MT_JOB_COM[ JOBNR = JOB-JOBNR ] ) ).

              CASE JOB-ZZ_SP_SELECTED.
                WHEN ABAP_FALSE.

                  " Inserted Job at the moment of sync was changed, update corresponding XJS CC
                  MO_XJS_SM->UPDATE_SERVICE_MEASURE(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                      SERVER           = MS_SYSTEM_MAP-SERVER
                      IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                      REQUEST_BODY     = ZCL_XJS_SERVICE_MEASURES=>UPDATE_JOB2SM( JOB = JOB )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(UPDT_SM_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(UPDT_SM_RESPONSE_ERROR)
                  ).
                  IF UPDT_SM_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_JOB_DETAIL.
                    APPEND VALUE #( BASE JOB

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = UPDT_SM_RESPONSE_SUCCESS-IDENTIFIER
                                    ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_SM_RESPONSE_SUCCESS-ETAG )
                                    ZZ_SM_STATE         = UPDT_SM_RESPONSE_SUCCESS-STATE

                    ) TO MO_ORDER->MT_JOB_DETAIL.
                    MO_ORDER->JOB_CHANGE( ).
                  ELSE.
                    " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                    ROLLBACK( ERROR_RESPONSE = UPDT_SM_RESPONSE_ERROR ).
                  ENDIF.

                WHEN ABAP_TRUE.

              ENDCASE.

            ENDIF.

          ELSE.

          ENDIF.

        WHEN 'U'. " UPDATE

          CASE JOB-ZZ_SP_SELECTED.
            WHEN ABAP_FALSE.
*          " Case Scenarios At Job Update:
*          " ----------------------------------------------
*          " 1. Job is rejected --> Update SM State to Reject Corresponding SM in XJS Job and clear SAP Job's SM Details
**          " 1. Job is rejected --> Delete Corresponding SM in XJS Job and clear SAP Job's SM Details ( CURRENTLY XENTRY DOES NOT PROVIDE A REJECT OR DELETE API ON SM )
*          " 2. Job is Unrejected --> Update SM State to Accepted with Job Details
**          " 2. Job is Unrejected --> Rebuild SM with Job Details
*          " 3. Job is changed within normal conditions --> update corresponding SM and Update SAP Job XJS Details
*
              IF JOB-REJECTED = ABAP_TRUE.

                IF LINE_EXISTS( MT_JOB_COM[ JOBNR = JOB-JOBNR ] ).

                  IF MT_JOB_COM[ JOBNR = JOB-JOBNR ]-REJECTED = ABAP_FALSE.
                    " 1. Job is rejected --> Reject Corresponding SM in XJS Job and clear SAP Job's SM Details
                    MO_XJS_SM->UPDATE_SERVICE_MEASURE(
                      EXPORTING
                        COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                        SERVER           = MS_SYSTEM_MAP-SERVER
                        IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                        REQUEST_BODY     = ZCL_XJS_SERVICE_MEASURES=>UPDATE_JOB2SM( JOB = JOB )
                      IMPORTING
                        RESPONSE_SUCCESS = UPDT_SM_RESPONSE_SUCCESS
                        RESPONSE_ERROR   = UPDT_SM_RESPONSE_ERROR
                    ).
                    IF UPDT_SM_RESPONSE_SUCCESS IS NOT INITIAL.
                      REFRESH MO_ORDER->MT_JOB_DETAIL.
                      APPEND VALUE #( BASE JOB

                                      CHGND               = 'U'
                                      SLCTD               = 'X'
                                      SLCTD_EXT           = 'X'

                                      ZZ_CC_IDENTIFIER    = UPDT_SM_RESPONSE_SUCCESS-IDENTIFIER
                                      ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_SM_RESPONSE_SUCCESS-ETAG )
                                      ZZ_SM_STATE         = UPDT_SM_RESPONSE_SUCCESS-STATE

                      ) TO MO_ORDER->MT_JOB_DETAIL.
                      MO_ORDER->JOB_CHANGE( ).
                    ELSE.
                      " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                      ROLLBACK( ERROR_RESPONSE = UPDT_SM_RESPONSE_ERROR ).
                    ENDIF.
                  ENDIF.

                ELSEIF ( IS_RFC_CALL = ABAP_TRUE ).
*                  IF MO_ORDER->MT_JOB_COM[ JOBNR = JOB-JOBNR ]-REJECTED = ABAP_FALSE.
                  " 1. Job is rejected --> Reject Corresponding SM in XJS Job and clear SAP Job's SM Details
                  MO_XJS_SM->UPDATE_SERVICE_MEASURE(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                      SERVER           = MS_SYSTEM_MAP-SERVER
                      IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                      REQUEST_BODY     = ZCL_XJS_SERVICE_MEASURES=>UPDATE_JOB2SM( JOB = JOB )
                    IMPORTING
                      RESPONSE_SUCCESS = UPDT_SM_RESPONSE_SUCCESS
                      RESPONSE_ERROR   = UPDT_SM_RESPONSE_ERROR
                  ).
                  IF UPDT_SM_RESPONSE_SUCCESS IS NOT INITIAL.
                    REFRESH MO_ORDER->MT_JOB_DETAIL.
                    APPEND VALUE #( BASE JOB

                                    CHGND               = 'U'
                                    SLCTD               = 'X'
                                    SLCTD_EXT           = 'X'

                                    ZZ_CC_IDENTIFIER    = UPDT_SM_RESPONSE_SUCCESS-IDENTIFIER
                                    ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_SM_RESPONSE_SUCCESS-ETAG )
                                    ZZ_SM_STATE         = UPDT_SM_RESPONSE_SUCCESS-STATE

                    ) TO MO_ORDER->MT_JOB_DETAIL.
                    MO_ORDER->JOB_CHANGE( ).
                  ELSE.
                    " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                    ROLLBACK( ERROR_RESPONSE = UPDT_SM_RESPONSE_ERROR ).
                  ENDIF.
                ENDIF.

              ELSEIF JOB-REJECTED = ABAP_FALSE AND MO_ORDER->MT_JOB_DB[ JOBNR = JOB-JOBNR ]-REJECTED = ABAP_TRUE.

*               " 2. Job is Unrejected --> Update SM State to Accepted with Job Details
                MO_XJS_SM->UPDATE_SERVICE_MEASURE(
                  EXPORTING
                    COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS
                    SERVER           = MS_SYSTEM_MAP-SERVER
                    IDENTIFIER       = CONV STRING( JOB-ZZ_CC_IDENTIFIER )
                    REQUEST_BODY     = ZCL_XJS_SERVICE_MEASURES=>UPDATE_JOB2SM( JOB = JOB )
                  IMPORTING
                    RESPONSE_SUCCESS = UPDT_SM_RESPONSE_SUCCESS
                    RESPONSE_ERROR   = UPDT_SM_RESPONSE_ERROR
                ).
                IF UPDT_SM_RESPONSE_SUCCESS IS NOT INITIAL.
                  REFRESH MO_ORDER->MT_JOB_DETAIL.
                  APPEND VALUE #( BASE JOB

                                  CHGND               = 'U'
                                  SLCTD               = 'X'
                                  SLCTD_EXT           = 'X'

                                  ZZ_CC_IDENTIFIER    = UPDT_SM_RESPONSE_SUCCESS-IDENTIFIER
                                  ZZ_CC_ETAG          = EXTRACT_ETAG( UPDT_SM_RESPONSE_SUCCESS-ETAG )
                                  ZZ_SM_STATE         = UPDT_SM_RESPONSE_SUCCESS-STATE

                  ) TO MO_ORDER->MT_JOB_DETAIL.
                  MO_ORDER->JOB_CHANGE( ).
                ELSE.
                  " ORD_SAVE should not do a commit, pass faulty action to wrapper for error log
                  ROLLBACK( ERROR_RESPONSE = UPDT_SM_RESPONSE_ERROR ).
                ENDIF.
              ENDIF.

            WHEN ABAP_TRUE.
            WHEN OTHERS.
          ENDCASE.

      ENDCASE.
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
