FUNCTION ZXJS_CREATE_JOB.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER
*"  EXPORTING
*"     VALUE(RESPONSE_SUCCESS) TYPE  ZXJST_T_JOB_POST_ENR_RES
*"     VALUE(RESPONSE_ERROR) TYPE  ZXJST_TY_STD_RES_ERROR
*"  EXCEPTIONS
*"      SYSTEM_MAPPING_NOT_FOUND
*"      NO_LINE_SELECTED
*"      ORDER_NOT_SELECTED
*"      VIN_OR_LICENSE_PLATE_EMPTY
*"----------------------------------------------------------------------
  DATA: ORDER_REQUEST_BODY TYPE ZXJST_T_JOB_POST_REQ.

  IF IO_ORDER IS BOUND.
    GO_ORDER   = IO_ORDER.
  ENDIF.

  PERFORM INITIALIZE_XJS.
  LO_XJS_JOB = ZCL_XJS_JOB=>GET_INSTANCE( ).

  IF IO_ORDER IS BOUND.
    GO_ORDER   = IO_ORDER.

    IF GO_ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL OR
       GO_ORDER->MS_VBAK_COM-LICPL IS NOT INITIAL.
      ORDER_REQUEST_BODY = VALUE #(
                                    LICENSE_PLATE_NUMBER       = COND #( WHEN GO_ORDER->MS_VBAK_COM-LICPL IS NOT INITIAL THEN CONDENSE(  GO_ORDER->MS_VBAK_COM-LICPL ) )
                                    INITIATOR                  = 'DMS' " MEANS CREATED BY SAP VSS
                                    DISTANCE_UNIT              = 'KM' "
                                    FIN_OR_VIN                 = COND #( WHEN GO_ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL THEN CONDENSE( GO_ORDER->MS_VBAK_COM-VHVIN ) ) "
                                    GROSS_NET_INDICATOR        = 'GROSS' "
                                    OFFER_PRICE_LOCKED         = 'false' "
                                    AUTOMATIC_TRANSFER         = 'false' "
                                    CURRENCY                   = GO_ORDER->MS_VBAK_COM-WAERK "
                                    STATE                      = 'ACCEPTANCE_DATE_PENDING' "
*                                    EXTERNAL_REFERENCES        = VALUE #(
*                                                                         ( )
*                                                                        )
                                    CERTIFIED_SERVICE_ADVISOR  = VALUE #( IDENTIFICATION = '' FIRST_NAME = '' LAST_NAME = '' )
                                    CERTIFIED_TECHNICIAN       = VALUE #( IDENTIFICATION = '' FIRST_NAME = '' LAST_NAME = '' )
                                    CERTIFIED_TECHNICIAN_GROUP = ''
                                    ME_CONNECT_STATE           = 'NONE'
                                    ORDER                      = ZCL_XJS_JOB=>GET_VSS_ORDER_HEADER( ORDER_NUMBER = GO_ORDER->MS_VBAK_COM-VBELN ORDER = GO_ORDER )
                                    CUSTOMER                   = ZCL_XJS_JOB=>GET_VSS_ORDER_CUSTOMER_INFO( CUSTOMER_NUMBER = GO_ORDER->MS_VBAK_COM-PARTNER ORDER = GO_ORDER )
                                    BASIC_AND_MAINTENANCE_DATA = ZCL_XJS_JOB=>GET_VSS_ORDER_BAM( ORDER_NUMBER = GO_ORDER->MS_VBAK_COM-VBELN ORDER = GO_ORDER )
                                    VEHICLE                    = ZCL_XJS_JOB=>GET_VSS_ORDER_VEHICLE( ORDER_NUMBER = GO_ORDER->MS_VBAK_COM-VBELN ORDER = GO_ORDER )
                                    CUSTOMER_CONCERNS          = VALUE #( FOR JOB IN GO_ORDER->MT_JOB_COM
                                                                          WHERE ( JOBNR <> '000000' AND REJECTED = SPACE ) " It should not be allowed to save an order with items assigned to job 0
                                                                         (
                                                                           TITLE                          = CONDENSE( JOB-DESCR1 ) "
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
                                                                           CUSTOMER_STATEMENT_NOTE        = ''                               "
                                                                           CAUSE                          = ''                               "
                                                                           REMEDY                         = ''                               "
                                                                           COMMENT                        = ''                               "
                                                                           CORRECTION                     = ''                               "
                                                                           DAMAGE_KEY_CODE                = ''                               "
                                                                           DAMAGE_KEY_DEFECT_TYPE_DESCRIP = ''                               "

*                                                                          Valid values: PARTS_NOT_AVAILABLE,PENDING_TIPS_CASE,MISSING_SOFTWARE_UPDATE,MISSING_WORKSHOP_CAPACITY,PENDING_FINANCIAL_CONFIRMATION_FROM_INSURANCE,
*                                                                                        PENDING_FINANCIAL_CONFIRMATION_FROM_CUSTOMER
*                                                                           VEHICLE_REPAIR_IS_BLOCKED_BY   = '' "
                                                                           WORK_ITEM_STATUS               = 'OPEN'                           " fixed
*                                                                           REPAIR_PAUSED                  = 'true'                          "
*                                                                           CERTIFIED_TECHNICIAN_GROUP     = ''               "
*                                                                           CERTIFIED_TECHNICIAN           = VALUE #(
*                                                                                                                     IDENTIFICATION = ''
*                                                                                                                     FIRST_NAME     = ''
*                                                                                                                     LAST_NAME      = ''
*                                                                                                                   )
*                                                                           EXTERNAL_REFERENCES            = VALUE #(
**                                                                                                                     ( ORIGIN = '' REFERENCE = '' )
*                                                                                                                   )
*                                                                           ESKULAB_DECISION               = VALUE #(
*                                                                                                                     AUTHORIZATION_NUMBER   = ''
*                                                                                                                     VALID_TO_MILEAGE_UNIT  = ''
*                                                                                                                     VALID_TO_MILEAGE       = ''
*                                                                                                                     DAMAGE_POSITION_STATUS = ''
*                                                                                                                     VALID_TO_DATE          = ''
*                                                                                                                   )
                                                                           OPERATIONS                     = VALUE #( FOR ITEM IN GO_ORDER->MT_VBAP_COM
                                                                                                                     WHERE ( JOBS = JOB-JOBNR AND ITCANC = SPACE AND ITCAT = 'P001' OR ITCAT = 'P008' )
                                                                                                                     (
                                                                                                                       ZM                      = COND #( WHEN ITEM-ITCAT = 'P008' THEN 'true' ELSE 'false' )  "
                                                                                                                       ORIGIN                  = 'DMS'                                                        "
                                                                                                                       DMS_ORIGIN              = 'LOCAL'                                                    "
                                                                                                                       DMS_EXTERNAL_ID         = CONDENSE( ITEM-POSNR )                                       "
                                                                                                                       SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )                                       "
                                                                                                                       OPERATION_NUMBER        = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )                   "
                                                                                                                       OPERATION_NUMBER_SHORT  = CONDENSE( ITEM-POSNR )                                       "
                                                                                                                       DESCRIPTION             = ITEM-DESCR1                                                   "
                                                                                                                       DESCRIPTION_EDITABLE    = 'true'                                                       "
*                                                                                                                       COMMENT                 = 'Comment'                                                   "
                                                                                                                       OPERATION_UNIT          = COND #( WHEN ITEM-VRKME <> 'H' THEN 'H' )                    "
                                                                                                                       OPERATION_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )                        "
                                                                                                                       PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM-BRTWR ) )                        "
                                                                                                                       PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )                        "
                                                                                                                       VALUE_EDITABLE          = 'true'                                                       "
                                                                                                                       CREATED_BY_ROLE         = 'SERVICEADVISOR' " Valid values: SERVICEADVISOR, TECHNICIAN  "
                                                                                                                       COMPLETED               = ''                                                           "
                                                                                                                       REFUND                  = ''                                                           "
*                                                                                                                       INVOICE_CODE            = ''                                                          "
                                                                                                                       EDIT_RESTRICTED         = 'NONE'                                                          "
*                                                                                                                       EDIT_RESTRICTED_COMMENT = ''                                                          "
*                                                                                                                       LAST_DMS_PRICE_UPDATE   = ''                                                          "
*                                                                                                                       PRICE_NAME              = ''                                                          "
                                                                                                                     )
                                                                                                                   )
                                                                           PARTS                          = VALUE #( FOR ITEM IN GO_ORDER->MT_VBAP_COM
                                                                                                                     WHERE ( JOBS = JOB-JOBNR AND ITCANC = SPACE AND ITCAT = 'P002' OR ITCAT = 'P009' )
                                                                                                                     (
                                                                                                                       ORIGIN                  = 'DMS'                                                        "
                                                                                                                       DMS_ORIGIN              = 'LOCAL'                                                    "
                                                                                                                       DMS_EXTERNAL_ID         = CONDENSE( ITEM-POSNR )                                        "
                                                                                                                       SEQUENCE_NUMBER         = CONDENSE( ITEM-POSNR )                                       "
                                                                                                                       PART                    = VALUE #(
                                                                                                                                                          NUMBER = CONDENSE( |{ ITEM-ITOBJID ALPHA = OUT }| )
                                                                                                                                                        )
                                                                                                                       DESCRIPTION             = CONDENSE( CONV STRING( ITEM-DESCR1 ) )                         "
                                                                                                                       NAME                    = CONDENSE( CONV STRING( ITEM-DESCR1 ) )                         "
                                                                                                                       QUANTITY                = CONDENSE( CONV STRING( ITEM-ZMENG ) )                         "
                                                                                                                       PRICE_NET_VALUE         = CONDENSE( CONV STRING( ITEM-NETWR ) )                         "
                                                                                                                       PRICE_GROSS_VALUE       = CONDENSE( CONV STRING( ITEM-BRTWR ) )                         "
                                                                                                                       EDIT_RESTRICTED         = 'NONE'                                                           "
*                                                                                                                       EDIT_RESTRICTED_COMMENT = ''                                                           "
*                                                                                                                       FAULT_LOCATIONS         = VALUE #( ( ) )

*                                                                                                                      Valid values: AVAILABLE_IMMEDIATELY, AVAILABLE_IN_1_TO_2_DAYS, NOT_AVAILABLE, NOT_AVAILABLE_DUE_TO_ERROR
      "
                                                                                                                       AVAILABILITY_LEVEL      = 'AVAILABLE_IMMEDIATELY'
*                                                                                                                       LAST_DMS_PRICE_UPDATE   = ''                                                           "

*                                                                                                                      VALID VALUES: SERVICEADVISOR, TECHNICIAN
                                                                                                                       CREATED_BY_ROLE         = 'SERVICEADVISOR'
*                                                                                                                       PRICE_NAME              = ''                                                           "
                                                                                                                       DAMAGE_CAUSING_PART     = ''                                                            "
                                                                                                                       CRITICAL                = 'true'                                                        "
                                                                                                                       REFUND                  = COND #( WHEN ITEM-/DBE/BACKLOG = 'X' THEN 'true' )            "
*                                                                                                                       COMPLETED               = ''                                                           "
*                                                                                                                       INVOICE_CODE            = ''                                                           "
*                                                                                                                       AVAILABILITY_DATE       = ''                                                           "
                                                                                                                     )
                                                                                                                   )
*                                                                           SERVICE_PACKAGES               = VALUE #(
*                                                                                                                     (
*                                                                                                                       NUMBER                      = '' "
*                                                                                                                       SEQUENCE_NUMBER             = '' "
*                                                                                                                       ORIGIN                      = '' "
*                                                                                                                       DMS_ORIGIN                  = '' "
*                                                                                                                       DMS_EXTERNAL_ID             = '' "
*                                                                                                                       DESCRIPTION                 = '' "
*                                                                                                                       INVOICE_CODE                = '' "
*                                                                                                                       REFUND                      = '' "
*                                                                                                                       COMPLETED                   = '' "
*                                                                                                                       META_PACKAGE_ID             = '' "
*                                                                                                                       EDIT_RESTRICTED             = '' "
*                                                                                                                       EDIT_RESTRICTED_COMMENT     = '' "
*                                                                                                                       SPPS_GROUP_PRICE_NAME       = '' "
*                                                                                                                       LAST_DMS_PRICE_UPDATE       = '' "
*                                                                                                                       OPERATIONS                     = VALUE #(
*                                                                                                                                                                 (
*                                                                                                                                                                   ORIGIN                  = '' "
*                                                                                                                                                                   SEQUENCE_NUMBER         = '' "
*                                                                                                                                                                   OPERATION_NUMBER        = '' "
*
*                                                                                                                                                                   OPERATION_NUMBER_SHORT  = '' "
*                                                                                                                                                                   OPERATION_VALUE         = '' "
*                                                                                                                                                                   OPERATION_UNIT          = '' "
*                                                                                                                                                                   VALUE_EDITABLE          = '' "
*                                                                                                                                                                   DESCRIPTION             = '' "
*                                                                                                                                                                   COMPLETED               = '' "
*                                                                                                                                                                   DMS_ORIGIN              = '' "
*                                                                                                                                                                   DMS_EXTERNAL_ID         = '' "
*                                                                                                                                                                   PRICE_GROSS_VALUE       = '' "
*                                                                                                                                                                   INVOICE_CODE            = '' "
*                                                                                                                                                                   EDIT_RESTRICTED         = '' "
*                                                                                                                                                                   EDIT_RESTRICTED_COMMENT = '' "
*                                                                                                                                                                   PRICE_NET_VALUE         = '' "
*                                                                                                                                                                   ZM                      = '' "
*                                                                                                                                                                   LAST_DMS_PRICE_UPDATE   = '' "
*                                                                                                                                                                   CREATED_BY_ROLE         = '' "
*                                                                                                                                                                   COMMENT                 = '' "
*                                                                                                                                                                   PRICE_NAME              = '' "
*                                                                                                                                                                   DESCRIPTION_EDITABLE    = '' "
*                                                                                                                                                                   REFUND                  = '' "
*                                                                                                                                                                 )
*                                                                                                                                                               )
*                                                                                                                       PARTS                          = VALUE #(
*                                                                                                                                                                 (
*                                                                                                                                                                   SEQUENCE_NUMBER         = '' "
*                                                                                                                                                                   QUANTITY                = '' "
*                                                                                                                                                                   CRITICAL                = '' "
**                                                                                                                                                                   PART                    = VALUE #(
**                                                                                                                                                                                                       ES1 = '' ES2 = '' NUMBER = ''
**                                                                                                                                                                                                    )
*                                                                                                                                                                   ORIGIN                  = '' "
*                                                                                                                                                                   DESCRIPTION             = '' "
*                                                                                                                                                                   AVAILABILITY_DATE       = '' "
*                                                                                                                                                                   COMPLETED               = '' "
*                                                                                                                                                                   INVOICE_CODE            = '' "
*                                                                                                                                                                   PRICE_GROSS_VALUE       = '' "
*                                                                                                                                                                   EDIT_RESTRICTED         = '' "
*                                                                                                                                                                   EDIT_RESTRICTED_COMMENT = '' "
*                                                                                                                                                                   FAULT_LOCATIONS         = VALUE #( ( ) ) "
*                                                                                                                                                                   PRICE_NET_VALUE         = '' "
*                                                                                                                                                                   AVAILABILITY_LEVEL      = '' "
*                                                                                                                                                                   LAST_DMS_PRICE_UPDATE   = '' "
*                                                                                                                                                                   NAME                    = '' "
*                                                                                                                                                                   CREATED_BY_ROLE         = '' "
*                                                                                                                                                                   PRICE_NAME              = '' "
*                                                                                                                                                                   DMS_ORIGIN              = '' "
*                                                                                                                                                                   DAMAGE_CAUSING_PART     = '' "
*                                                                                                                                                                   REFUND                  = '' "
*                                                                                                                                                                   DMS_EXTERNAL_ID         = '' "
*                                                                                                                                                                 )
*                                                                                                                                                               )
*                                                                                                                       PRICE_TYPE                  = '' "
*                                                                                                                       PRICES                      = VALUE #(
*                                                                                                                                                              SPPS_NET_VALUE                 = ''
*                                                                                                                                                              SPPS_GROSS_VALUE               = ''
*                                                                                                                                                              DMS_NET_VALUE                  = ''
*                                                                                                                                                              DMS_GROSS_VALUE                = ''
*                                                                                                                                                              SERVICE_MANAGEMENT_GROSS_VALUE = ''
*                                                                                                                                                            )
*                                                                                                                       USER_FRIENDLY_TEXT          = '' "
*                                                                                                                       USER_FRIENDLY_TEXT_LANGUAGE = '' "
*                                                                                                                     )
*                                                                                                                   )
                                                                         )
                                                                        )


*                                   SERVICE_MEASURES            = COND #( WHEN CREATE_FULL = 'X' THEN VALUE #(
*                                                                         (
*                                                                                  CODEWORD                       = '' "
*                                                                                  ORIGIN                         = '' "
*                                                                                  DESCRIPTION                    = '' "
*                                                                                  TYPE                           = '' "
*                                                                                  AUTOMATIC_PACKAGE_SELECTION    = '' "
*                                                                                  DOWNTIME                       = '' "
*                                                                                  CERTIFIED_TECHNICIAN_GROUP     = '' "
*                                                                                  CERTIFIED_TECHNICIAN           = VALUE #(
*                                                                                                                            IDENTIFICATION = ''
*                                                                                                                            FIRST_NAME     = ''
*                                                                                                                            LAST_NAME      = ''
*                                                                                                                           )
*                                                                                  WORK_ITEM_STATUS               = '' "
*                                                                                  REPAIR_PAUSED                  = '' "
*                                                                                  OPERATIONS                     = VALUE #( ( ) ) "
**                                                                                  SERVICE_MEASURE_PACKAGE        = VALUE #(
**                                                                                                                            NUMBER          = '' "
**                                                                                                                            DESCRIPTION     = '' "
**                                                                                                                            OPERATION_VALUE = '' "
**                                                                                                                            OPERATION_UNIT  = '' "
**                                                                                                                            DMS_EXTERNAL_ID = '' "
**                                                                                                                            REFUND          = '' "
**                                                                                                                            COMPLETED       = '' "
**                                                                                                                            ORIGIN          = '' "
**                                                                                                                            PARTS           = VALUE #( ( ) ) "
**                                                                                                                            OPERATIONS      = VALUE #( ( ) ) "
**                                                                                                                          )
*                                                                                  PARTS                          = VALUE #( ( ) ) "
*                                                                                  DAMAGE_KEY_CODE                = '' "
*                                                                                  DAMAGE_KEY_DEFECT_TYPE_DESCRIP = '' "
*                                                                                  COMMENT                        = '' "
*                                                                                  STATE                          = '' "
*                                                                                  REASON_FOR_REFUSAL             = '' "
*                                                                                  DMS_EXTERNAL_ID                = '' "
*                                                                                  VEHICLE_REPAIR_IS_BLOCKED_BY   = '' "
*                                                                                )
*                                                                       )
*                                                                     )
      ).

      LO_XJS_JOB->CREATE_V2_JOB_WITH_ENRICHMENT(
        EXPORTING
          COMPANY_CODE     = S_SYSTEM_MAP-BUKRS
          SERVER           = S_SYSTEM_MAP-SERVER
          REQUEST_BODY     = ORDER_REQUEST_BODY
        IMPORTING
          RESPONSE_SUCCESS = RESPONSE_SUCCESS
          RESPONSE_ERROR   = RESPONSE_ERROR
      ).
      IF RESPONSE_ERROR IS NOT INITIAL.
        MESSAGE |{ RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORTITLE } - { RESPONSE_ERROR-ERRORINFOVISIBLETOUSER-ERRORDESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
      ELSE.
*       USING THE RESPONSE BODY TO ADD XENTRY DETAIL IN VSS ORDER
        PERFORM SET_XENTRY_DATA_FOR_ORDER USING RESPONSE_SUCCESS.
      ENDIF.

    ELSE.
      RAISE VIN_OR_LICENSE_PLATE_EMPTY.
    ENDIF.

  ELSE.
    RAISE ORDER_NOT_SELECTED.
  ENDIF.

ENDFUNCTION.
