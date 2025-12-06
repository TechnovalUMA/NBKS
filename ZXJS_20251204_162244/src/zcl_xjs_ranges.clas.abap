class ZCL_XJS_RANGES definition
  public
  final
  create private .

public section.
  type-pools ZXJST .

  types:
    BEGIN OF NAME_MAPPING,
        ABAP TYPE ABAP_COMPNAME,
        JSON TYPE STRING,
      END OF NAME_MAPPING .
  types:
    NAME_MAPPINGS    TYPE HASHED TABLE OF NAME_MAPPING WITH UNIQUE KEY ABAP .

  data LT_NAME_MAPPINGS type NAME_MAPPINGS .

  class-methods GET_INSTANCE
    returning
      value(RO_XJS_RANGES) type ref to ZCL_XJS_RANGES .
  methods GET_RANGES
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      value(FIELDNAME) type STRING optional
    exporting
      value(RESPONSE_SUCCESS) type ZXJST_TY_RANGES_GETALL_RES_S
      value(RESPONSE_ERROR) type ZXJST_TY_STD_RES_ERROR .
  PROTECTED SECTION.
  PRIVATE SECTION.

    CLASS-DATA MO_INSTANCE TYPE REF TO ZCL_XJS_RANGES .
    DATA LO_AUTHENTICATE TYPE REF TO ZCL_XP_AUTHENTICATE .
    DATA LO_DATABASE TYPE REF TO ZCL_XP_DATABASE .
    DATA LO_HTTP_CLIENT TYPE REF TO ZCL_XP_HTTP_CLIENT .

    METHODS CONSTRUCTOR .
ENDCLASS.



CLASS ZCL_XJS_RANGES IMPLEMENTATION.


  METHOD CONSTRUCTOR.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    CREATE OBJECT LO_AUTHENTICATE.
    LO_DATABASE = ZCL_XP_DATABASE=>GET_INSTANCE( ).
*& -------------------------------------------------------------------------- *
    LT_NAME_MAPPINGS = VALUE #(
       ( ABAP = 'ERROR_ID'                       JSON = 'error_id' )
       ( ABAP = 'PROBLEM_ID'                     JSON = 'problem_id' )
       ( ABAP = 'SOURCE'                         JSON = 'source' )
       ( ABAP = 'JOB_INCLUDE'                    JSON = 'job_include' )
       ( ABAP = 'JOBSEARCH_INCLUDE'              JSON = 'jobsearch_include' )
       ( ABAP = 'JOB_STATE'                      JSON = 'job_state' )
       ( ABAP = 'JOB_INITIATOR'                  JSON = 'job_initiator' )
       ( ABAP = 'JOB_TYPE'                       JSON = 'job_type' )
       ( ABAP = 'JOB_ARCHIVE_BY'                 JSON = 'job_archiveBy' )
       ( ABAP = 'JOB_CURRENCY'                   JSON = 'job_currency' )
       ( ABAP = 'JOB_DISTANCE_UNIT'              JSON = 'job_distanceUnit' )
       ( ABAP = 'JOB_GROSS_NET_INDICATOR'        JSON = 'job_grossNetIndicator' )
       ( ABAP = 'JOB_VEHICLE_ENGINE_TYPE'        JSON = 'job_vehicle_engineType' )
       ( ABAP = 'JOB_VEHICLE_SERVICE_SCOPES'     JSON = 'job_vehicle_serviceScopes' )
       ( ABAP = 'JOB_VEHICLE_MAINT_CONC '        JSON = 'job_vehicle_maintenanceConcept' )
       ( ABAP = 'JOB_VEHICLE_MAINT_CONC_WRK'     JSON = 'job_vehicle_maintenanceConceptWrk' )
       ( ABAP = 'JOB_VEHICLE_VEHICLE_TYPE'       JSON = 'job_vehicle_vehicleType' )
       ( ABAP = 'JOB_VEHICLE_VEHICLE_DIVISION'   JSON = 'job_vehicle_vehicleDivision' )
       ( ABAP = 'JOB_VEHICLE_COMPANY_ID'         JSON = 'job_vehicle_companyId' )
       ( ABAP = 'JOB_VEHICLE_ENGINE_FUEL_TYPE_T' JSON = 'job_vehicle_engineFuelTypeTag' )
       ( ABAP = 'JOB_BNM_DATA_ODM_SRC '          JSON = 'job_basicAndMaintenanceData_odometerSource' )
       ( ABAP = 'JOB_BNM_DATA_ODM_UNIT'          JSON = 'job_basicAndMaintenanceData_odometer_unit' )
       ( ABAP = 'JOB_BNM_DATA_DSBDOCUSTATE'      JSON = 'job_basicAndMaintenanceData_dsbDocuState' )
       ( ABAP = 'JOB_BNM_DATA_SERVICE_EXT'       JSON = 'job_basicAndMaintenanceData_serviceExtent' )
       ( ABAP = 'SERVICE_MEASURE_STATE'          JSON = 'serviceMeasure_state' )
       ( ABAP = 'SERVICE_MEASURE_INCLUDE '       JSON = 'serviceMeasure_include' )
       ( ABAP = 'SERVICE_MEASURE_SMP_OPER_UNIT ' JSON = 'serviceMeasure_serviceMeasurePackage_operationUnit' )
       ( ABAP = 'PART_ORIGIN'                    JSON = 'part_origin' )
       ( ABAP = 'PART_DMS_ORIGIN'                JSON = 'part_dmsOrigin' )
       ( ABAP = 'PART_EDIT_RESTRICTED'           JSON = 'part_editRestricted' )
       ( ABAP = 'PART_CREATED_BY_ROLE'           JSON = 'part_createdByRole' )
       ( ABAP = 'PART_AVAILABILITY_LEVEL'        JSON = 'part_availabilityLevel' )
       ( ABAP = 'OPERATION_ORIGIN'               JSON = 'operation_origin' )
       ( ABAP = 'OPERATION_DMS_ORIGIN'           JSON = 'operation_dmsOrigin' )
       ( ABAP = 'OPERATION_OPERATION_UNIT '      JSON = 'operation_operationUnit' )
       ( ABAP = 'OPERATION_EDIT_RESTRICTED'      JSON = 'operation_editRestricted' )
       ( ABAP = 'OPERATION_CREATED_BY_ROLE'      JSON = 'operation_createdByRole' )
       ( ABAP = 'CUSTOMER_CONCERN_INCLUDE'       JSON = 'customerConcern_include' )
       ( ABAP = 'CUSTOMER_CONCERN_ORIGIN '       JSON = 'customerConcern_origin' )
       ( ABAP = 'CUSTOMER_CONCERN_TYPE'          JSON = 'customerConcern_type' )
       ( ABAP = 'CUSTOMER_CONCERN_VALID_TO_MILA' JSON = 'customerConcern_validToMilageUnit' )
       ( ABAP = 'CUSTOMER_CONCERN_REPRODUCIBLE'  JSON = 'customerConcern_reproducible' )
       ( ABAP = 'CUSTOMER_CONCERN_DOCUMENT_REF'  JSON = 'customerConcern_document_reference' )
       ( ABAP = 'CUSTOMER_CONCERN_DOCUMENT_TYPE' JSON = 'customerConcern_document_type' )
       ( ABAP = 'SERVICE_PACKAGE_ORIGIN'         JSON = 'servicePackage_origin' )
       ( ABAP = 'SERVICE_PACKAGE_DMS_ORIGIN'     JSON = 'servicePackage_dmsOrigin' )
       ( ABAP = 'SERVICE_PACKAGE_EDIT_RESTRICT'  JSON = 'servicePackage_editRestricted' )
       ( ABAP = 'SERVICE_PACKAGE_PRICE_TYPE'     JSON = 'servicePackage_priceType' )
       ( ABAP = 'ATTACHMENT_ORIGIN'              JSON = 'attachment_origin' )
    ).
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_INSTANCE.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    IF MO_INSTANCE IS NOT BOUND.
      MO_INSTANCE = NEW #( ).
    ENDIF.
    RO_XJS_RANGES = MO_INSTANCE.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD GET_RANGES.
*& -------------------------------------------------------------------------- *
*&  Date:  19.02.2025
*&  Technical Consultant: Ahmed Hassanein
*& -------------------------------------------------------------------------- *
*&  Purpose of this Method:
*& --------------------------
*&
*& -------------------------------------------------------------------------- *
*&                      D A T A     D E C L A R A T I O N
*& -------------------------------------------------------------------------- *
    DATA: LIF_HTTP_CLIENT         TYPE REF TO IF_HTTP_CLIENT,

          R_JSON                  TYPE STRING,
          EV_TOKEN_TYPE           TYPE STRING,
          EV_ACCESS_TOKEN         TYPE STRING,

          LV_CONTENT_LENGTH_VALUE TYPE I,
          LV_CODE                 TYPE I,
          LV_REASON               TYPE STRING.
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    LO_AUTHENTICATE->LOGIN(
      EXPORTING
        IV_COMPANY_CODE = COMPANY_CODE
        IV_SERVER       = SERVER
      IMPORTING
        EV_TOKEN_TYPE   = EV_TOKEN_TYPE
        EV_ACCESS_TOKEN = EV_ACCESS_TOKEN
    ).

    LIF_HTTP_CLIENT = ZCL_XP_HTTP_CLIENT=>GET_INSTANCE(
      EXPORTING
        IS_API          = COND #( WHEN LINE_EXISTS( LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                             APPLICATION_TYPE = 'XJS'
                                                                             API_RESOURCE     = 'RANGES'
                                                                             CRUD_TYPE        = 'GET'
                                                                             BY_ID            = '' ] )
                                  THEN LO_DATABASE->MT_API_URL[ SERVER           = SERVER
                                                                APPLICATION_TYPE = 'XJS'
                                                                API_RESOURCE     = 'RANGES'
                                                                CRUD_TYPE        = 'GET'
                                                                BY_ID            = '' ]
                                )
        IV_TOKEN        = EV_ACCESS_TOKEN
      CHANGING
        IO_DATABASE     = LO_DATABASE                " XJS: SAP Database Query
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->REQUEST->SET_HEADER_FIELDS(
      FIELDS = VALUE #(
                        ( NAME = 'Content-Type'   VALUE = 'application/json; charset=utf-8' )
     )
    ).

    IF FIELDNAME IS NOT INITIAL.

    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA: LT_FORMFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_FORM_FIELDS_CS(
      CHANGING
        FIELDS = LT_FORMFIELDS                 " Form fields
    ).

    DATA: LT_HEADERFIELDS TYPE TIHTTPNVP.
    LIF_HTTP_CLIENT->REQUEST->GET_HEADER_FIELDS(
      CHANGING
        FIELDS = LT_HEADERFIELDS               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->SEND(
      EXPORTING
        TIMEOUT                    = IF_HTTP_CLIENT=>CO_TIMEOUT_INFINITE   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                                     " Communication Error
        HTTP_INVALID_STATE         = 2                                     " Invalid state
        HTTP_PROCESSING_FAILED     = 3                                     " Error when processing method
        HTTP_INVALID_TIMEOUT       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RECEIVE(
      EXCEPTIONS
        HTTP_COMMUNICATION_FAILURE = 1                   " Communication Error
        HTTP_INVALID_STATE         = 2                   " Invalid state
        HTTP_PROCESSING_FAILED     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
    BREAK-POINT ID ZXJS.
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->RESPONSE->GET_STATUS(
      IMPORTING
        CODE   = LV_CODE                                 " HTTP Status Code
        REASON = LV_REASON                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    IF SY-UNAME = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(LV_CODE_S) = CONV STRING( LV_CODE ).
      CASE LV_CODE_S+0(1).
        WHEN '2'.                                        " Successful
          /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON            = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-USER
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE
*                                             PRETTY_NAME       = /UI2/CL_JSON=>PRETTY_MODE-NONE
                                             ASSOC_ARRAYS      = ABAP_TRUE
                                             ASSOC_ARRAYS_OPT  = ABAP_TRUE
                                             NAME_MAPPINGS     = LT_NAME_MAPPINGS
*                                             NAME_MAPPINGS     = VALUE #(
*                                                                           ( ABAP = '' JSON = 'acceptancePerformedAtVehicle' )
*                                                                        )
                                     CHANGING  DATA            = RESPONSE_SUCCESS ).

*         HTTP Code 200! Success!
*          MESSAGE S000(ZXJS).
*         call database agent to persist the ranges

*         in case user queried a specific fieldname then to persist you have to delete all records
*         with that fieldname prior to persisting the updated fieldname list


        WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
          /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                               PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                               NAME_MAPPINGS = LT_NAME_MAPPINGS
                                     CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 400! Client Error!
*          MESSAGE E001(ZXJS).
        WHEN '5'.                                        " Internal server error or technical error
          /UI2/CL_JSON=>DESERIALIZE( EXPORTING JSON        = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                                               PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-USER
                                     CHANGING  DATA        = RESPONSE_ERROR ).

*         HTTP Code 500! Server Error!
*          MESSAGE E002(ZXJS).
        WHEN OTHERS.
      ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(LV_URL)       = LIF_HTTP_CLIENT->CREATE_ABS_URL( ).
    DATA(LV_URI_PCRE) = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE ).

    REPLACE ALL OCCURRENCES OF PCRE LV_URI_PCRE IN LV_URL WITH ''.

    LO_DATABASE->LOG_API_CALL(
      IV_LOG = VALUE #(
                        COMPANY_CODE       = COMPANY_CODE
                        SERVER             = SERVER
                        LOG_DATE           = SY-DATUM
                        LOG_TIME           = SY-UZEIT
                        LOG_LEVEL          = COND #( WHEN LV_CODE_S+0(1) = '2' THEN 'INFO'
                                                     WHEN LV_CODE_S+0(1) = '4' OR LV_CODE_S+0(1) = '5' THEN 'ERROR'
                                                   )
                        HTTP_METHOD        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_method' ] ) THEN LT_HEADERFIELDS[ NAME = '~request_method' ]-VALUE )
                        REQUEST_URI        = COND #( WHEN LINE_EXISTS( LT_HEADERFIELDS[ NAME = '~request_uri' ]    ) THEN LT_HEADERFIELDS[ NAME = '~request_uri' ]-VALUE )
                        SERVICE_NAME       = LV_URL
                        REQUEST_HEADERS    = /UI2/CL_JSON=>SERIALIZE( DATA = LT_HEADERFIELDS PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_PARAMETERS = /UI2/CL_JSON=>SERIALIZE( DATA = LT_FORMFIELDS   PRETTY_NAME = /UI2/CL_JSON=>PRETTY_MODE-CAMEL_CASE )
                        REQUEST_BODY       = LIF_HTTP_CLIENT->REQUEST->GET_CDATA( )
                        RESPONSE_BODY      = LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( )
                        STATUS_CODE        = LV_CODE
                        LOG_TIMESTAMP      = XCO_CP=>SY->MOMENT( XCO_CP_TIME=>TIME_ZONE->USER )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE
                        CREATED_BY         = SY-UNAME
                    )
    ).
*& -----------
*& -------------------------------------------------------------------------- *
    LIF_HTTP_CLIENT->CLOSE(
      EXCEPTIONS
        HTTP_INVALID_STATE = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF SY-SUBRC <> 0.
      MESSAGE ID SY-MSGID TYPE SY-MSGTY NUMBER SY-MSGNO
        WITH SY-MSGV1 SY-MSGV2 SY-MSGV3 SY-MSGV4.
    ENDIF.
*& -------------------------------------------------------------------------- *
*    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.
ENDCLASS.
