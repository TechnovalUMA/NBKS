CLASS ZCL_XHPJS_ORD_AX_ZXHPJS_SYNC DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPE-POOLS ZXHPT .

    INTERFACES IF_BADI_INTERFACE .
    INTERFACES /DBE/IF_OE_ACTION_EXE .
  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA MV_ACTION TYPE /DBE/OE_ACTION .
    DATA MO_ORD_OBJECT TYPE REF TO /DBE/CL_ORD_OBJECT .
    DATA MO_ORDER TYPE REF TO /DBE/CL_ORDER .
    DATA:
      MT_SYSTEM_MAP TYPE TABLE OF ZXP_SYSTEM_MAP .
    DATA MS_SYSTEM_MAP TYPE ZXP_SYSTEM_MAP .
    DATA OWN_LOGICAL_SYSTEM TYPE TBDLS-LOGSYS .
    DATA MO_XHPJS_JOB TYPE REF TO ZCL_XHPJS_JOB .
    DATA MT_JOB_COM TYPE /DBE/JOB_COM_TT .
    DATA MT_JOB_DB TYPE /DBE/JOB_COM_TT .
    DATA MT_VBAP_COM TYPE /DBE/VBAP_COM_TT .
    DATA MT_VBAP_DB TYPE /DBE/VBAP_COM_TT .
    DATA MT_LTEXT_COM TYPE /DBE/LT_LTEXT_TT .
    DATA MT_LTEXT_DB TYPE /DBE/LT_LTEXT_TT .
    DATA MO_CL_ORD_TEXT TYPE REF TO /DBE/CL_ORD_TEXT .
    DATA MO_CL_LTEXT TYPE REF TO /DBE/CL_LTEXT .

    METHODS EXTRACT_ETAG
      IMPORTING
        !IV_ETAG       TYPE STRING DEFAULT '"1745797594045"'
      RETURNING
        VALUE(RV_ETAG) TYPE STRING .
    METHODS EXTRACT_LTEXT .
    METHODS INITIALIZE_XHPJS_WORKSPACE .
    METHODS CALL_ORDER_ENGINE
      IMPORTING
        !IV_EVENT     TYPE /DBE/OE_EVENT
        !IV_NO_COMMIT TYPE ABAP_BOOL DEFAULT ABAP_FALSE .
    METHODS BUILD_REQUEST_FOR_JOB_CREATE
      RETURNING
        VALUE(REQUEST_BODY) TYPE ZXHPT_TY_CRT_JOB_W_DET_REQ .
    METHODS SET_XENTRY_DATA_FOR_ORDER
      IMPORTING
        VALUE(CREATE_RESPONSE_SUCCESS) TYPE ZXHPT_TY_PJS_JOB .
    METHODS SYNC_FROM_ORD_GET .
    METHODS PREPARE_ITEM_DETAIL
      CHANGING
        !CS_ITEM_DETAIL TYPE /DBE/S_POS .
ENDCLASS.



CLASS ZCL_XHPJS_ORD_AX_ZXHPJS_SYNC IMPLEMENTATION.


  METHOD /DBE/IF_OE_ACTION_EXE~EXECUTION.
*& ------------------------------------------------------------------- *
    DATA: LO_SRS    TYPE REF TO /DBE/CL_ORD_SRS_ORDER,
          LV_DUMMY,
          MESSAGE   TYPE STRING,
          ITEM      TYPE /DBE/VBAP_COM,
          LT_RETURN TYPE BAPIRET2_T.

    FIELD-SYMBOLS: <JOB>  TYPE /DBE/JOB_COM,
                   <TASK> TYPE /DBE/TASK_COM.
*& ------------------------------------------------------------------- *
    CHECK SY-TCODE(10) = '/DBE/ORDER'.
*& ------------------------------------------------------------------- *
    MO_ORDER ?= IO_ORD_OBJECT.

    SELECT SINGLE
      FROM ZXP_INT_SCENARIO
    FIELDS *
      WHERE ORDER_TYPE = @MO_ORDER->MS_VBAK_COM-H_AUFART
      INTO @DATA(INTEGRATION_SCENARIO).

    CASE INTEGRATION_SCENARIO-APPLICATION_TYPE.
      WHEN 'XHPJS'.

        LO_SRS = NEW #( MO_ORDER ).

        IF LINE_EXISTS( MO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ] ).
          LO_SRS ?= MO_ORDER->MT_OBJECTS[ CLASSNAME = '/DBE/CL_ORD_SRS_ORDER' ]-OBJREF.
        ENDIF.

        INITIALIZE_XHPJS_WORKSPACE( ).
        EXTRACT_LTEXT( ).
        CLEAR: ITEM, LT_RETURN[].
*& ------------------------------------------------------------------- *
        IF ( MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE OR
             MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE OR
             MO_ORDER->MS_DIALOG_CONTROL-ACTVT = /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY ).

          CASE MO_ORDER->MS_OE_CONTROL-EVENT.
            WHEN 'ORD_GET'.       " SYNC AT THE MOMENT OF OPENING
              SYNC_FROM_ORD_GET( ).
              CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
*& ------------------------------------------------------------------- *
            WHEN 'ORD_SAVE'.
              CASE MO_ORDER->MS_DIALOG_CONTROL-ACTVT.
                WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_CREATE OR
                     /DBE/CL_ORDER_ENGINE=>C_ACTVT_COPY.

                  MO_XHPJS_JOB->CREATE_JOB_WITH_DETAILS(
                    EXPORTING
                      COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS                 " Company Code
                      SERVER           = MS_SYSTEM_MAP-SERVER                " Server
                      REQUEST_BODY     = BUILD_REQUEST_FOR_JOB_CREATE( )
                    IMPORTING
                      RESPONSE_SUCCESS = DATA(CREATE_RESPONSE_SUCCESS)
                      RESPONSE_ERROR   = DATA(CREATE_RESPONSE_ERROR)
                  ).
                  IF CREATE_RESPONSE_ERROR IS NOT INITIAL.
                    MESSAGE |{ CREATE_RESPONSE_ERROR-ERROR_INFO-ERROR_CODE } - { CREATE_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION } - { CREATE_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
                  ELSE.
                    SET_XENTRY_DATA_FOR_ORDER( CREATE_RESPONSE_SUCCESS ).

*               A New XHPJS Job &1 Is Created And Linked To VSS Order &2
*               MESSAGE S016(ZXHPJS) WITH CREATE_RESPONSE_SUCCESS-JOB_ID CREATE_RESPONSE_SUCCESS-ORDER-DMS_EXTERNAL_ID.
                    MO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
                    MO_ORDER->MO_BAL->SAVE( ).
                    CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
                  ENDIF.

                WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE.
                  CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
                WHEN /DBE/CL_ORDER_ENGINE=>C_ACTVT_DISPLAY.
                WHEN OTHERS.
              ENDCASE.
            WHEN 'ORD_DELETE'.     " DELETE JOB
              MO_XHPJS_JOB->DELETE_JOB_BY_ID(
                EXPORTING
                  COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS                  " Company Code
                  SERVER           = MS_SYSTEM_MAP-SERVER                 " Server
                  IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_ID )
                IMPORTING
                  RESPONSE_SUCCESS = DATA(DELETE_RESPONSE_SUCCESS)
                  RESPONSE_ERROR   = DATA(DELETE_RESPONSE_ERROR)
              ).
              IF DELETE_RESPONSE_ERROR IS INITIAL.
                MESSAGE |{ DELETE_RESPONSE_ERROR-ERROR_INFO-ERROR_CODE } - { DELETE_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION } - { DELETE_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
              ELSE.
*           Job &1 is deleted from VSS Order &2
*           MESSAGE S017(ZXHPJS) WITH CREATE_RESPONSE_SUCCESS-JOB_ID CREATE_RESPONSE_SUCCESS-ORDER-DMS_EXTERNAL_ID.
                MO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
                MO_ORDER->MO_BAL->SAVE( ).
                CV_SUCCESS = /DBE/CL_ORDER_ENGINE=>C_ACTION_OK.
              ENDIF.
*& ------------------------------------------------------------------- *

            WHEN OTHERS.
          ENDCASE.
        ENDIF.
*& ---------------------------------------------------------------------------------------- *
        MO_ORDER->MS_DIALOG_CONTROL-OK_CODE     = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
        MO_ORDER->MS_ORD_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
*& ---------------------------------------------------------------------------------------- *
    ENDCASE.
*& ---------------------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD BUILD_REQUEST_FOR_JOB_CREATE.
*& ------------------------------------------------------------------- *
    SELECT
      FROM MARA
    FIELDS MATNR, ZZPART_NUMBER
       FOR ALL ENTRIES IN @MO_ORDER->MT_VBAP_COM
     WHERE MATNR = @MO_ORDER->MT_VBAP_COM-MATNR18
       AND ZZPART_NUMBER IS NOT INITIAL
      INTO TABLE @DATA(LT_MATERIALS).
*& ------------------------------------------------------------------- *
    " Request object to create a new job with a predefined set of parts groups and parts inside. All parts are treated as manually entered parts.
    " Inside a parts group you need to provide the following properties:
    " - identNumber (the technical reference will be created from this)
    " - description (if not provided, description based on the ident number will be created)
    " - keyword (optional) The parts inside a parts group use this properties
    " - partNumber (will not be verified)
    " - es1 (optional, 2 digits)
    " - es2 (optional, 4 digits)
    " - quantity (positive integer value) Any other properties will be ignored.
    REQUEST_BODY = VALUE #(

                            " maxLength: 50
                            " external ID provided by a DMS client. If present, the job is considered as a DMS job with special properties/features in the UI.
                            DMS_ORDER_ID = CONDENSE( |{ MO_ORDER->MS_VBAK_COM-VBELN ALPHA = OUT WIDTH = 10 }| )

                            " maxLength: 1000
                            " user provided description of the job. if undefined/empty the current date will be used.
                            DESCRIPTION  = MO_ORDER->MS_VBAK_COM-VHVIN

                            " ownership of a job, enables a shared ownership where not just a user can access a job. The object is defined by the initiating system.
                            " The content will not be verified e.g. that a userid or suboutlet id exists)
                            OWNER        = VALUE #(
                                                    " maxLength: 128
                                                    " external id of a user, e.g. EMEAID or a unique email address. not used for authentication
*                                                    USER_ID      = |D8LABIBA|
                                                    USER_ID      = SY-UNAME

                                                    " maxLength: 32
                                                    " main outlet id of the organisation using a given job. informative only.
                                                    OUTLET_ID    = 'QAT02'

                                                    " maxLength: 32
                                                    " (sub-) organisation using the given job. (GS number). The UI only allows access to jobs with the same suboutlet ID as the currently selected outlet.
                                                    SUBOUTLET_ID = COND #( WHEN MO_XHPJS_JOB IS BOUND
                                                                           THEN MO_XHPJS_JOB->GET_SUBOUTLET(
                                                                                                             COMPANY_CODE = MS_SYSTEM_MAP-BUKRS         " Company Code
                                                                                                             SERVER       = MS_SYSTEM_MAP-SERVER        " Server
                                                                                                           )-SUBOUTLET
                                                                           ELSE '' )
                                                  )
                            " 64 CHARACTER UUID OF THE ORDER -- NO DMS UUID EXISTS, THEREFORE OMIT IT
                            JOB_ID       = ''

                            " a list of groups of parts ("inquiries" or "concerns") inside of a single job
                            PARTS_GROUPS = VALUE #(
                                                    FOR JOB IN MO_ORDER->MT_JOB_COM
*                                                    WHERE ( JOBNR <> '000000' )
                                                    (
                                                      " minLength: 36
                                                      " maxLength: 36
                                                      " readOnly: true
                                                      " UUID for easy syncronizing. Will not change after creation. To sync the record just update all with the same UUID and delete the rest.
                                                      GROUP_ID     = ''

                                                      " maxLength: 32
                                                      " FIN/VIN, model number, aggregate number. That number will be used to set a boundary of the iParts inquiry
                                                      " (i.e. it defines the entry point of the parts information application) type: string)
                                                      IDENT_NUMBER = COND #(
                                                                             WHEN MO_ORDER->MS_VBAK_COM-VHVIN  IS NOT INITIAL THEN MO_ORDER->MS_VBAK_COM-VHVIN
                                                                             WHEN MO_ORDER->MS_VBAK_COM-VMODEL IS NOT INITIAL THEN MO_ORDER->MS_VBAK_COM-VMODEL
                                                                           )
*                                                      IDENT_NUMBER = CONDENSE( CONV STRING( JOB-JOBNR )

                                                      " maxLength: 300
                                                      " free text describing the set, provided by the user
*                                                      DESCRIPTION  = COND #( WHEN MO_ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL THEN MO_ORDER->MS_VBAK_COM-VHVIN )
*                                                      DESCRIPTION  = CONDENSE( JOB-DESCR1 )
                                                      DESCRIPTION  = CONDENSE( |{ CONDENSE( JOB-DESCR1 ) } { CONDENSE( JOB-DESCR2 ) } { CONDENSE( JOB-DESCR3 ) } { CONDENSE( JOB-DESCR4 ) }| )

                                                      " ISO time stamp of the creation date
*                                                      CREATED      = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                                                      " ISO time stamp of the last update date
*                                                      MODIFIED     = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

*                                                     " Single part object with all attributes available to a consumer
                                                      PARTSLIST    = VALUE #( FOR PART IN MO_ORDER->MT_VBAP_COM
                                                                              WHERE ( JOBS = JOB-JOBNR AND ( ITCAT = 'P002' OR ITCAT = 'P009' ) )
                                                                             (
                                                                               " UUID of this object. Will be generated by the server and is immutable later.
*                                                                               PART_ID           = ''
                                                                               PART_ID           = CONDENSE( CONV STRING( PART-POSNR ) )

                                                                               " maxLength: 32
                                                                               " the base part number without any extensions (ES1/ES2) in input format (normal order, no spaces)
                                                                               PART_NUMBER       = COND #( WHEN LINE_EXISTS( LT_MATERIALS[ MATNR = PART-MATNR18 ] )
                                                                                                           THEN LT_MATERIALS[ MATNR = PART-MATNR18 ]-ZZPART_NUMBER                     "
                                                                                                           ELSE CONDENSE( |{ PART-ITOBJID ALPHA = OUT }| ) )                           "

                                                                               " maxLength: 2
                                                                               " 2 digit ES1 value of the part number
                                                                               ES1               = ''         " FOR NOW, WE DON'T MAINTAIN ES NUMBERS IN SAP

                                                                               " maxLength: 4
                                                                               " 4 digit ES2 value of the part number
                                                                               ES2               = ''         " FOR NOW, WE DON'T MAINTAIN ES NUMBERS IN SAP

                                                                               " maxLength: 64
                                                                               " custom part name, either from the catalogue or edited by the user
*                                                                               PART_NAME         = CONDENSE( CONV STRING( PART-POSNR ) )
                                                                               PART_NAME         = CONDENSE( |{ CONDENSE( PART-DESCR1 ) } { CONDENSE( PART-DESCR2 ) } { CONDENSE( PART-DESCR3 ) } { CONDENSE( PART-DESCR4 ) }| )

                                                                               " description of what the part is
                                                                               PART_DESCRIPTION  = CONDENSE( |{ CONDENSE( PART-DESCR1 ) } { CONDENSE( PART-DESCR2 ) } { CONDENSE( PART-DESCR3 ) } { CONDENSE( PART-DESCR4 ) }| )

                                                                               " minimum: 0
                                                                               " maximum: 999.99
                                                                               " quantity value of the part. Allowed decimal format is 5.2 (5 digits, 2 factional digits)
                                                                               QUANTITY          = CONV /DBE/AMOUNT( PART-ZMENG )
*                                                                               QUANTITY          = CONDENSE( CONV STRING( PART-ZMENG ) )

                                                                               PRICES            = VALUE #(
                                                                                                            GROSS_PRICE = CONV /DBE/AMOUNT( PART-BRTWR )
                                                                                                            NET_PRICE   = CONV /DBE/AMOUNT( PART-NETWR )
                                                                                                          )

                                                                               " Can be 'central' if the part was added from the iParts backend or 'local' if the part was added manually by the user.
                                                                               ORIGIN            = 'LOCAL'
                                                                             )
                                                      )

                                                      " maxLength: 1000
                                                      " user provided name/title of this parts group.
                                                      GROUP_TITLE  = CONDENSE( |{ CONDENSE( JOB-DESCR1 ) } { CONDENSE( JOB-DESCR2 ) } { CONDENSE( JOB-DESCR3 ) } { CONDENSE( JOB-DESCR4 ) }| )

                                                      " maxLength: 1000
                                                      " single string of keyword(s) provided by the user.
                                                      KEYWORD      = REDUCE STRING( INIT PART_NAMES = VALUE #( )
                                                                                    FOR <ITEM> IN MO_ORDER->MT_VBAP_COM
                                                                                    " TABLE MO_ORDER->MT_VBAP_COM DOES NOT HAVE A PRIMARY KEY
*                                                                                    FILTER #( MO_ORDER->MT_VBAP_COM
*                                                                                              USING KEY PRIMARY_KEY
*                                                                                              WHERE JOBS  = JOB-JOBNR
*                                                                                            )
                                                                                    NEXT PART_NAMES = COND #(
                                                                                                              WHEN
                                                                                                                     <ITEM>-JOBS  = JOB-JOBNR
                                                                                                               AND ( <ITEM>-ITCAT = 'P002'
                                                                                                                OR   <ITEM>-ITCAT = 'P009' )
                                                                                                              THEN |{ PART_NAMES } { <ITEM>-DESCR1 }| )
                                                                                  )
*                                                      KEYWORD      = CONDENSE( CONV STRING( JOB-JOBNR ) )
                                                    )
                            )
    ).
*& ------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD CALL_ORDER_ENGINE.

    DATA:
      LV_NO_CLONE        LIKE MO_ORDER->MS_DIALOG_CONTROL-NO_CLONE,
      LV_RECURSION_DEPTH LIKE MO_ORDER->MS_OE_CONTROL-RECURSION_DEPTH,
      LV_DIALOG          LIKE MO_ORDER->MS_DIALOG_CONTROL-DIALOG,
      LS_BAPIRET         TYPE BAPIRET2,
      LT_BAPIRET         TYPE BAPIRET2_T,
      LV_ERROR           TYPE ABAP_BOOL.

*    MO_LOG->CLEAR( ).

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
*    MO_LOG->ADD_FROM_BAPI( IT_BAPIRET = LT_BAPIRET[] ).
    IF LV_ERROR = ABAP_TRUE AND LT_BAPIRET IS NOT INITIAL.
      MO_ORDER->BAL_ADD_BAPIRET2( LT_BAPIRET ).
      MO_ORDER->MO_BAL->SAVE( ).
      MO_ORDER->ROLLBACK_INT( ).
    ENDIF.
*& ------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD EXTRACT_ETAG.
    RV_ETAG = REPLACE( VAL = IV_ETAG PCRE = '"' WITH = '' OCC = 0 ).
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
        READ TABLE MO_ORDER->MT_VBAP_DB ASSIGNING <VBAP_DB> INDEX LV_INDEX.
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


  METHOD SET_XENTRY_DATA_FOR_ORDER.

*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.

    SELECT
      FROM MARA
    FIELDS MATNR, ZZPART_NUMBER
       FOR ALL ENTRIES IN @MO_ORDER->MT_VBAP_COM
     WHERE MATNR = @MO_ORDER->MT_VBAP_COM-MATNR18
       AND ZZPART_NUMBER IS NOT INITIAL
      INTO TABLE @DATA(LT_MATERIALS).

*   JOBS
    LOOP AT MO_ORDER->MT_JOB_COM INTO DATA(JOB). " WHERE JOBNR <> '000000'.
      IF LINE_EXISTS( CREATE_RESPONSE_SUCCESS-PARTS_GROUPS[ DESCRIPTION = JOB-DESCR1 ] ).
        DATA(CC) = CREATE_RESPONSE_SUCCESS-PARTS_GROUPS[ DESCRIPTION = JOB-DESCR1 ].
        APPEND VALUE #( BASE JOB
                        CHGND               = 'U'
                        SLCTD               = 'X'
                        SLCTD_EXT           = 'X'

                        ZZ_GROUP_ID         = CC-GROUP_ID
        ) TO MO_ORDER->MT_JOB_DETAIL.
        MO_ORDER->JOB_CHANGE( ).

*       ITEMS
        LOOP AT MO_ORDER->MT_VBAP_COM INTO DATA(ITEM).

*         GET ZZPART NUMBER
          IF LINE_EXISTS( LT_MATERIALS[ MATNR = ITEM-MATNR18 ] ).
            DATA(PART_NUMBER) = LT_MATERIALS[ MATNR = ITEM-MATNR18 ]-ZZPART_NUMBER.
          ENDIF.

          IF LINE_EXISTS( CC-PARTSLIST[ PART_NUMBER = PART_NUMBER ] ).
            DATA(PART) = CC-PARTSLIST[ PART_NUMBER = PART_NUMBER ].
            APPEND VALUE #( BASE ITEM
                            CHGND               = 'U'
                            SLCTD               = 'X'
                            SLCTD_EXT           = 'X'

                            ZZ_PART_ID         = PART-PART_ID
            ) TO MO_ORDER->MT_ITEM_DETAIL.
            MO_ORDER->ITEM_CHANGE( ).
          ENDIF.
        ENDLOOP.
      ENDIF.
    ENDLOOP.

*   HEADER
*   USING THE RESPONSE BODY TO ADD XENTRY DETAIL IN VSS ORDER
    MO_ORDER->MS_HEADER_DETAIL = VALUE #( BASE MO_ORDER->MS_VBAK_COM
                                          CHGND          = 'U'
                                          SLCTD          = 'X'
                                          ZZ_JOB_ID      = CREATE_RESPONSE_SUCCESS-JOB_ID
                                          ZZ_JOB_PJS_URL = CREATE_RESPONSE_SUCCESS-XHPI_URL
                                        ).
    MO_ORDER->HEADER_CHANGE( ).

  ENDMETHOD.


  METHOD SYNC_FROM_ORD_GET.
*& -------------------------------------------------------------- *
*&   For this interface, update happens only from xentry side
*&  Since The XHPJS Collection does not provide update API for the Job Resource.
*&  sync will only happen with xentry one way
*& -------------------------------------------------------------- *
    DATA:
      ITEM    TYPE /DBE/S_POS,
      E_VRFMG TYPE VRFMG.
    CHECK MO_ORDER->MS_VBAK_COM-ZZ_JOB_ID IS NOT INITIAL.

*   Sync Could perform a Delete + Create
    MO_XHPJS_JOB->GET_JOB_BY_ID(
      EXPORTING
        COMPANY_CODE     = MS_SYSTEM_MAP-BUKRS                  " Company Code
        SERVER           = MS_SYSTEM_MAP-SERVER                 " Server
        IDENTIFIER       = CONV STRING( MO_ORDER->MS_VBAK_COM-ZZ_JOB_ID )
      IMPORTING
        RESPONSE_SUCCESS = DATA(GETBYID_RESPONSE_SUCCESS)
        RESPONSE_ERROR   = DATA(GETBYID_RESPONSE_ERROR)
    ).
    IF GETBYID_RESPONSE_ERROR IS NOT INITIAL.
      MESSAGE |{ GETBYID_RESPONSE_ERROR-ERROR_INFO-ERROR_CODE } - { GETBYID_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION } - { GETBYID_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION }| TYPE 'I' DISPLAY LIKE 'E'.
    ELSE.

*      IF SY-UNAME = 'AHMED.NASR'.
*        BREAK-POINT.
*      ENDIF.

*     1.  Loop local → check if missing in remote → DELETE
      LOOP AT MO_ORDER->MT_JOB_COM INTO DATA(JOB). " WHERE JOBNR <> '000000'.
        IF LINE_EXISTS( GETBYID_RESPONSE_SUCCESS-PARTS_GROUPS[ GROUP_ID = JOB-ZZ_GROUP_ID ] ).
          DATA(CC) = GETBYID_RESPONSE_SUCCESS-PARTS_GROUPS[ GROUP_ID = JOB-ZZ_GROUP_ID ].
*         Traverse items related to the job
          LOOP AT MO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR AND ( ITCAT EQ 'P002' OR ITCAT = 'P009' ).
            IF LINE_EXISTS( CC-PARTSLIST[ PART_ID = ITEM-ZZ_PART_ID ] ).
              DATA(CC_PART) = CC-PARTSLIST[ PART_ID = ITEM-ZZ_PART_ID ].
              IF ITEM-ZMENG <> CONV /DBE/AMOUNT( CC_PART-QUANTITY )           OR
                 ITEM-BRTWR <> CONV /DBE/AMOUNT( CC_PART-PRICES-GROSS_PRICE ) OR
                 ITEM-NETWR <> CONV /DBE/AMOUNT( CC_PART-PRICES-NET_PRICE ).
                ITEM = VALUE #( LET PART_DESC = XCO_CP=>STRING( CC_PART-PART_NAME )
                                IN
                                BASE ITEM

                                CHGND                = 'U'
                                SLCTD                = 'X'
                                SLCTD_EXT            = 'X'

                                ITOBJID              = |{ CC_PART-PART_NUMBER }|
                                DESCR1               = PART_DESC->FROM( 1   )->TO( 40  )->VALUE
                                DESCR2               = PART_DESC->FROM( 41  )->TO( 80  )->VALUE
                                DESCR3               = PART_DESC->FROM( 81  )->TO( 120 )->VALUE
                                DESCR4               = PART_DESC->FROM( 121 )->TO( 160 )->VALUE
                                ZMENG                = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-QUANTITY )           = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-QUANTITY ) )
                                KWMENG               = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-QUANTITY )           = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-QUANTITY ) )
                                KBMENG               = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-QUANTITY )           = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-QUANTITY ) )
                                NETWR                = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICES-NET_PRICE )   = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICES-NET_PRICE ) )
                                BRTWR                = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICES-GROSS_PRICE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICES-GROSS_PRICE ) )
                ).
                APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
                READ TABLE MO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
                MO_ORDER->SET_EXT_SLCTD(
                  IV_INDEX   = SY-TABIX
                  IV_TABNAME = 'MT_VBAP_COM'
                ).
                CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_CHANGE ).
              ENDIF.
            ELSE.
*                 Part does not exist on Xentry Job --> Delete Item
              APPEND VALUE #( BASE ITEM
                              CHGND     = 'D'
                              SLCTD     = 'X'
                              SLCTD_EXT = 'X'
              ) TO MO_ORDER->MT_ITEM_DETAIL.
*                  APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
              READ TABLE MO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
              MO_ORDER->SET_EXT_SLCTD(
                IV_INDEX   = SY-TABIX
                IV_TABNAME = 'MT_VBAP_COM'
              ).
              CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_DELETE ).
            ENDIF.
            CLEAR CC_PART.
          ENDLOOP.
        ELSE.
*         First delete any linked items
*         LOOP AT MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR.
          LOOP AT MO_ORDER->MT_VBAP_COM INTO ITEM WHERE JOBS = JOB-JOBNR.
            APPEND VALUE #( BASE ITEM
                            CHGND     = 'D'
                            SLCTD     = 'X'
                            SLCTD_EXT = 'X'
            ) TO MO_ORDER->MT_ITEM_DETAIL.
            READ TABLE MO_ORDER->MT_VBAP_COM WITH KEY POSNR = ITEM-POSNR TRANSPORTING NO FIELDS.
            MO_ORDER->SET_EXT_SLCTD(
              IV_INDEX   = SY-TABIX                 " Interne Tabellen, aktueller Zeilenindex
              IV_TABNAME = 'MT_VBAP_COM'                   " Vollständiger Komponentenname
            ).
          ENDLOOP.
          CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_DELETE ).
*         Does not exist → Remote Deletion Detected → Remove it from VSS Order
          APPEND VALUE #( BASE JOB
                          CHGND     = 'D'
                          SLCTD     = 'X'
                          SLCTD_EXT = 'X'
          ) TO MO_ORDER->MT_JOB_DETAIL.
          READ TABLE MO_ORDER->MT_JOB_COM WITH KEY JOBNR = JOB-JOBNR TRANSPORTING NO FIELDS.
          MO_ORDER->SET_EXT_SLCTD(
            IV_INDEX   = SY-TABIX             " Interne Tabellen, aktueller Zeilenindex
            IV_TABNAME = 'MT_JOB_COM'                   " Vollständiger Komponentenname
          ).
          CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_DELETE ).
        ENDIF.
      ENDLOOP.
    ENDIF.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
*    IF SY-UNAME = 'AHMED.NASR'.
*      BREAK-POINT.
*    ENDIF.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
*     2.  Loop remote → check if exists in local
*	    •	If missing → INSERT
    LOOP AT GETBYID_RESPONSE_SUCCESS-PARTS_GROUPS INTO CC.
      IF LINE_EXISTS( MO_ORDER->MT_JOB_COM[ ZZ_GROUP_ID = CC-GROUP_ID ] ).

        JOB = MO_ORDER->MT_JOB_COM[ ZZ_GROUP_ID = CC-GROUP_ID ].

*         If same → check operations and parts → UPDATE if needed
        LOOP AT CC-PARTSLIST INTO CC_PART.

          IF ( NOT LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ JOBS = JOB-JOBNR ZZ_PART_ID = CC_PART-PART_ID ] ) ) AND
               CC_PART-PART_NUMBER IS NOT INITIAL.
            CLEAR ITEM.

            SELECT SINGLE
              FROM MARA
            FIELDS MATNR
             WHERE ZZPART_NUMBER = @CC_PART-PART_NUMBER
              INTO @DATA(MATERIAL_NUMBER).
            IF SY-SUBRC = 0.
              ITEM = VALUE #( ITCAT   = 'P002'
                              ITOBJID = |{ MATERIAL_NUMBER ALPHA = IN WIDTH = 18 }|
                              MATNR40 = |{ MATERIAL_NUMBER ALPHA = IN WIDTH = 18 }| ).
            ELSE.
              ITEM = VALUE #( ITCAT   = 'P009'
                              ITOBJID = |{ CC_PART-PART_NUMBER }|
                              MATNR18 = |112233:MB|
                              MATNR40 = |112233:MB| ).
            ENDIF.

            PREPARE_ITEM_DETAIL(
              CHANGING
                CS_ITEM_DETAIL = ITEM                 " Structure for Items in Order Processing
            ).

            SELECT SINGLE
              FROM @MT_VBAP_COM AS ITEMS
            FIELDS MAX( ITEMS~TASKNR ) AS TASKNR,
                   MAX( ITEMS~SORT_NR ) AS SORTNR
             WHERE JOBS = @JOB-JOBNR
              INTO ( @DATA(TASKNR), @DATA(SORTNR) ).

            ITEM = VALUE #( LET ITEM_DESCRIPTION = XCO_CP=>STRING( CC_PART-PART_NAME )
                            IN
                            BASE ITEM
                            CHGND                = 'I'
                            SLCTD_EXT            = 'X'
                            JOBS                 = JOB-JOBNR
                            TASKNR               = COND #( WHEN TASKNR IS INITIAL THEN JOB-JOBNR ELSE TASKNR )
                            ZZ_PART_ID           = CC_PART-PART_ID

                            ITOBJID             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN |{ CC_PART-PART_NUMBER }|                       ELSE |{ MATERIAL_NUMBER }| )
                            MATNR40             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN '112233:MB'                                     ELSE |{ MATERIAL_NUMBER }| )
                            MATNR18             = COND #( WHEN MATERIAL_NUMBER IS INITIAL THEN |{ CC_PART-PART_NUMBER ALPHA = IN WIDTH = 18 }| ELSE |{ MATERIAL_NUMBER }| )

*                            ITOBJID              = |{ CC_PART-PART_NUMBER }|
*                            MATNR40              = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PART_NUMBER ALPHA = IN WIDTH = 18 }| )
*                            MATNR18              = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PART_NUMBER ALPHA = IN WIDTH = 18 }| )

                            SORT_NR              = SORTNR + 1
                            DESCR1               = ITEM_DESCRIPTION->FROM( 1   )->TO( 40  )->VALUE
                            DESCR2               = ITEM_DESCRIPTION->FROM( 41  )->TO( 80  )->VALUE
                            DESCR3               = ITEM_DESCRIPTION->FROM( 81  )->TO( 120 )->VALUE
                            DESCR4               = ITEM_DESCRIPTION->FROM( 121 )->TO( 160 )->VALUE

                            NETWR                = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICES-NET_PRICE )   = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICES-NET_PRICE ) )
                            BRTWR                = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICES-GROSS_PRICE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICES-GROSS_PRICE ) )
                            ZMENG                = CONV /DBE/AMOUNT( CC_PART-QUANTITY )
                            ZIEME                = 'EA'
                            VRKME                = 'EA'
                            MEINS                = 'EA'
                            KMEIN                = 'EA'
                            PRSOK                = 'X'
                            GEWEI                = 'KG'      " WEIGHT UNIT
                            SKTOF                = 'X'       " CASH DISCOUNT
                            MATKL                = '2000'    " Parts
                            KTGRM                = 'PT'      " Parts
            ).
            APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
            CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW ).
          ENDIF.
        ENDLOOP.
      ELSE.
        JOB = VALUE #( LET JOB_DESCRIPION = XCO_CP=>STRING( CC-DESCRIPTION )
                       IN
                       CHGND            = 'I'
                       SLCTD_EXT        = 'X'
                       SLCTD            = 'X'

                       VBELN            = MO_ORDER->MS_VBAK_COM-VBELN
                       JOBNR            = MO_ORDER->GET_NEXT_JOBNR( )
                       SYNC_JOB_TASK    = 'X'                            " Synchronize Job and Task FLAG
                       DESCR1           = JOB_DESCRIPION->FROM( 1   )->TO( 40  )->VALUE
                       DESCR2           = JOB_DESCRIPION->FROM( 41  )->TO( 80  )->VALUE
                       DESCR3           = JOB_DESCRIPION->FROM( 81  )->TO( 120 )->VALUE
                       DESCR4           = JOB_DESCRIPION->FROM( 121 )->TO( 160 )->VALUE

                       ZZ_GROUP_ID      = CC-GROUP_ID
        ).
        CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_JOB_NEW ).

        LOOP AT CC-PARTSLIST INTO CC_PART.

          IF ( NOT LINE_EXISTS( MO_ORDER->MT_VBAP_COM[ JOBS = JOB-JOBNR ZZ_PART_ID = CC_PART-PART_ID ] ) ) AND
               CC_PART-PART_NUMBER IS NOT INITIAL.
            CLEAR ITEM.

            SELECT SINGLE
              FROM MARA
            FIELDS MATNR
             WHERE ZZPART_NUMBER = @CC_PART-PART_NUMBER
              INTO @MATERIAL_NUMBER.
            IF SY-SUBRC = 0.
              ITEM = VALUE #( ITCAT   = 'P002'
                              ITOBJID = |{ MATERIAL_NUMBER ALPHA = IN WIDTH = 18 }|
                              MATNR40 = |{ MATERIAL_NUMBER ALPHA = IN WIDTH = 18 }| ).
            ELSE.
              ITEM = VALUE #( ITCAT   = 'P009'
                              ITOBJID = |{ CC_PART-PART_NUMBER }|
                              MATNR18 = |112233:MB|
                              MATNR40 = |112233:MB| ).
            ENDIF.

            PREPARE_ITEM_DETAIL(
              CHANGING
                CS_ITEM_DETAIL = ITEM                 " Structure for Items in Order Processing
            ).

            SELECT SINGLE
              FROM @MT_VBAP_COM AS ITEMS
            FIELDS MAX( ITEMS~TASKNR ) AS TASKNR,
                   MAX( ITEMS~SORT_NR ) AS SORTNR
             WHERE JOBS = @JOB-JOBNR
              INTO ( @TASKNR, @SORTNR ).

            ITEM = VALUE #( LET ITEM_DESCRIPTION = XCO_CP=>STRING( CC_PART-PART_NAME )
                            IN
                            BASE ITEM
                            CHGND                = 'I'
                            SLCTD_EXT            = 'X'
                            JOBS                 = JOB-JOBNR
                            TASKNR               = COND #( WHEN TASKNR IS INITIAL THEN JOB-JOBNR ELSE TASKNR )
                            ZZ_PART_ID           = CC_PART-PART_ID

                            ITOBJID              = |{ CC_PART-PART_NUMBER }|
                            MATNR40              = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PART_NUMBER ALPHA = IN WIDTH = 18 }| )
                            MATNR18              = COND #( WHEN ITEM-ITCAT = 'P009' THEN '112233:MB' ELSE |{ CC_PART-PART_NUMBER ALPHA = IN WIDTH = 18 }| )
                            SORT_NR              = SORTNR + 1
                            DESCR1               = ITEM_DESCRIPTION->FROM( 1   )->TO( 40  )->VALUE
                            DESCR2               = ITEM_DESCRIPTION->FROM( 41  )->TO( 80  )->VALUE
                            DESCR3               = ITEM_DESCRIPTION->FROM( 81  )->TO( 120 )->VALUE
                            DESCR4               = ITEM_DESCRIPTION->FROM( 121 )->TO( 160 )->VALUE

                            NETWR                = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICES-NET_PRICE )   = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICES-NET_PRICE ) )
                            BRTWR                = COND #( WHEN CONV /DBE/AMOUNT( CC_PART-PRICES-GROSS_PRICE ) = 0 THEN 1 ELSE CONV /DBE/AMOUNT( CC_PART-PRICES-GROSS_PRICE ) )
                            ZMENG                = CONV /DBE/AMOUNT( CC_PART-QUANTITY )
                            ZIEME                = 'EA'
                            VRKME                = 'EA'
                            MEINS                = 'EA'
                            KMEIN                = 'EA'
                            PRSOK                = 'X'
                            GEWEI                = 'KG'      " WEIGHT UNIT
                            SKTOF                = 'X'       " CASH DISCOUNT
                            MATKL                = '2000'    " Parts
                            KTGRM                = 'PT'      " Parts
            ).
            APPEND ITEM TO MO_ORDER->MT_ITEM_DETAIL.
            CALL_ORDER_ENGINE( /DBE/CL_ORDER_ENGINE=>C_ORD_ITEM_NEW ).
          ENDIF.
        ENDLOOP.
      ENDIF.
    ENDLOOP.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
    MO_ORDER->MS_DIALOG_CONTROL-OK_CODE     = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
    MO_ORDER->MS_ORD_DIALOG_CONTROL-OK_CODE = /DBE/CL_ORDER_ENGINE=>/DBE/IF_OE_CONSTANTS~C_ACTION_OK.
*& ---------------------------------------------------------------------------------------- *
*& ---------------------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD INITIALIZE_XHPJS_WORKSPACE.

    MO_XHPJS_JOB = ZCL_XHPJS_JOB=>GET_INSTANCE( ).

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
    ENDIF.

  ENDMETHOD.
ENDCLASS.
