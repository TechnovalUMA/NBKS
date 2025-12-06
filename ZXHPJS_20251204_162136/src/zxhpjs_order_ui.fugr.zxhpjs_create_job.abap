FUNCTION ZXHPJS_CREATE_JOB.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IO_ORDER) TYPE REF TO  /DBE/CL_ORDER
*"  EXPORTING
*"     VALUE(RESPONSE_SUCCESS) TYPE  ZXHPT_TY_PJS_JOB
*"     VALUE(RESPONSE_ERROR) TYPE  ZXHPT_TY_TECH_ERROR_DTO
*"  EXCEPTIONS
*"      SYSTEM_MAPPING_NOT_FOUND
*"      NO_LINE_SELECTED
*"      ORDER_NOT_SELECTED
*"      VIN_OR_LICENSE_PLATE_EMPTY
*"----------------------------------------------------------------------
  DATA: ORDER_REQUEST_BODY TYPE ZXHPT_TY_CRT_JOB_W_DET_REQ.

  PERFORM INITIALIZE_XHPJS.
  LO_XHPJS_JOB = ZCL_XHPJS_JOB=>GET_INSTANCE( ).

  IF IO_ORDER IS BOUND.
    GO_ORDER   = IO_ORDER.

    IF GO_ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL OR
       GO_ORDER->MS_VBAK_COM-LICPL IS NOT INITIAL.

      SELECT
        FROM MARA
      FIELDS MATNR, ZZPART_NUMBER
         FOR ALL ENTRIES IN @GO_ORDER->MT_VBAP_COM
       WHERE MATNR = @GO_ORDER->MT_VBAP_COM-MATNR18
         AND ZZPART_NUMBER IS NOT INITIAL
        INTO TABLE @DATA(LT_MATERIALS).

      " Request object to create a new job with a predefined set of parts groups and parts inside. All parts are treated as manually entered parts.
      " Inside a parts group you need to provide the following properties:
      " - identNumber (the technical reference will be created from this)
      " - description (if not provided, description based on the ident number will be created)
      " - keyword (optional) The parts inside a parts group use this properties
      " - partNumber (will not be verified)
      " - es1 (optional, 2 digits)
      " - es2 (optional, 4 digits)
      " - quantity (positive integer value) Any other properties will be ignored.
      ORDER_REQUEST_BODY = VALUE #(
                                    " maxLength: 50
                                    " external ID provided by a DMS client. If present, the job is considered as a DMS job with special properties/features in the UI.
                                    DMS_ORDER_ID = CONDENSE( |{ GO_ORDER->MS_VBAK_COM-VBELN ALPHA = OUT WIDTH = 10 }| )

                                    " maxLength: 1000
                                    " user provided description of the job. if undefined/empty the current date will be used.
                                    DESCRIPTION  = GO_ORDER->MS_VBAK_COM-VHVIN

                                    " ownership of a job, enables a shared ownership where not just a user can access a job. The object is defined by the initiating system.
                                    " The content will not be verified e.g. that a userid or suboutlet id exists)
                                    OWNER        = VALUE #(
                                                            " maxLength: 128
                                                            " external id of a user, e.g. EMEAID or a unique email address. not used for authentication
*                                                          USER_ID      = |D8LABIBA|
                                                            USER_ID      = SY-UNAME

                                                            " maxLength: 32
                                                            " main outlet id of the organisation using a given job. informative only.
                                                            OUTLET_ID    = 'QAT02'

                                                            " maxLength: 32
                                                            " (sub-) organisation using the given job. (GS number). The UI only allows access to jobs with the same suboutlet ID as the currently selected outlet.
                                                            SUBOUTLET_ID = COND #( WHEN LO_XHPJS_JOB IS BOUND
                                                                                   THEN LO_XHPJS_JOB->GET_SUBOUTLET(
                                                                                                                     COMPANY_CODE = S_SYSTEM_MAP-BUKRS         " Company Code
                                                                                                                     SERVER       = S_SYSTEM_MAP-SERVER        " Server
                                                                                                                   )-SUBOUTLET
                                                                                   ELSE '' )
                                                          )
                                    " 64 CHARACTER UUID OF THE ORDER -- NO DMS UUID EXISTS, THEREFORE OMIT IT
                                    JOB_ID       = ''

                                    " a list of groups of parts ("inquiries" or "concerns") inside of a single job
                                    PARTS_GROUPS = VALUE #(
                                                            FOR JOB IN GO_ORDER->MT_JOB_COM
*                                                          WHERE ( JOBNR <> '000000' )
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
                                                                                     WHEN GO_ORDER->MS_VBAK_COM-VHVIN  IS NOT INITIAL THEN GO_ORDER->MS_VBAK_COM-VHVIN
                                                                                     WHEN GO_ORDER->MS_VBAK_COM-VMODEL IS NOT INITIAL THEN GO_ORDER->MS_VBAK_COM-VMODEL
                                                                                   )
*                                                            IDENT_NUMBER = CONDENSE( CONV STRING( JOB-JOBNR )

                                                              " maxLength: 300
                                                              " free text describing the set, provided by the user
*                                                            DESCRIPTION  = COND #( WHEN GO_ORDER->MS_VBAK_COM-VHVIN IS NOT INITIAL THEN GO_ORDER->MS_VBAK_COM-VHVIN )
*                                                            DESCRIPTION  = CONDENSE( JOB-DESCR1 )
                                                              DESCRIPTION  = CONDENSE( |{ CONDENSE( JOB-DESCR1 ) } { CONDENSE( JOB-DESCR2 ) } { CONDENSE( JOB-DESCR3 ) } { CONDENSE( JOB-DESCR4 ) }| )

                                                              " ISO time stamp of the creation date
*                                                            CREATED      = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

                                                              " ISO time stamp of the last update date
*                                                            MODIFIED     = |{ XCO_CP=>SY->MOMENT( )->AS( XCO_CP_TIME=>FORMAT->ISO_8601_EXTENDED )->VALUE }Z|

*                                                           " Single part object with all attributes available to a consumer
                                                              PARTSLIST    = VALUE #( FOR PART IN GO_ORDER->MT_VBAP_COM
                                                                                      WHERE ( JOBS = JOB-JOBNR AND ( ITCAT = 'P002' OR ITCAT = 'P009' ) )
                                                                                     (
                                                                                       " UUID of this object. Will be generated by the server and is immutable later.
*                                                                                     PART_ID           = ''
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
*                                                                                     PART_NAME         = CONDENSE( CONV STRING( PART-POSNR ) )
                                                                                       PART_NAME         = CONDENSE( |{ CONDENSE( PART-DESCR1 ) } { CONDENSE( PART-DESCR2 ) } { CONDENSE( PART-DESCR3 ) } { CONDENSE( PART-DESCR4 ) }| )

                                                                                       " description of what the part is
                                                                                       PART_DESCRIPTION  = CONDENSE( |{ CONDENSE( PART-DESCR1 ) } { CONDENSE( PART-DESCR2 ) } { CONDENSE( PART-DESCR3 ) } { CONDENSE( PART-DESCR4 ) }| )

                                                                                       " minimum: 0
                                                                                       " maximum: 999.99
                                                                                       " quantity value of the part. Allowed decimal format is 5.2 (5 digits, 2 factional digits)
                                                                                       QUANTITY          = CONV /DBE/AMOUNT( PART-ZMENG )
*                                                                                     QUANTITY          = CONDENSE( CONV STRING( PART-ZMENG ) )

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
                                                                                            FOR <ITEM> IN GO_ORDER->MT_VBAP_COM
                                                                                            " TABLE GO_ORDER->MT_VBAP_COM DOES NOT HAVE A PRIMARY KEY
*                                                                                          FILTER #( GO_ORDER->MT_VBAP_COM
*                                                                                                    USING KEY PRIMARY_KEY
*                                                                                                    WHERE JOBS  = JOB-JOBNR
*                                                                                                  )
                                                                                            NEXT PART_NAMES = COND #(
                                                                                                                      WHEN
                                                                                                                             <ITEM>-JOBS  = JOB-JOBNR
                                                                                                                       AND ( <ITEM>-ITCAT = 'P002'
                                                                                                                        OR   <ITEM>-ITCAT = 'P009' )
                                                                                                                      THEN |{ PART_NAMES } { <ITEM>-DESCR1 }| )
                                                                                          )
*                                                            KEYWORD      = CONDENSE( CONV STRING( JOB-JOBNR ) )
                                                            )
                                    )
      ).

      LO_XHPJS_JOB->CREATE_JOB_WITH_DETAILS(
        EXPORTING
          COMPANY_CODE     = S_SYSTEM_MAP-BUKRS                 " Company Code
          SERVER           = S_SYSTEM_MAP-SERVER                " Server
          REQUEST_BODY     = ORDER_REQUEST_BODY
        IMPORTING
          RESPONSE_SUCCESS = DATA(CREATE_RESPONSE_SUCCESS)
          RESPONSE_ERROR   = DATA(CREATE_RESPONSE_ERROR)
      ).
      IF CREATE_RESPONSE_ERROR IS NOT INITIAL.
        MESSAGE |{ CREATE_RESPONSE_ERROR-ERROR_INFO-APPLICATION_NAME } - { CREATE_RESPONSE_ERROR-ERROR_INFO-ERROR_DESCRIPTION } - { CREATE_RESPONSE_ERROR-ERROR_INFO-DEVELOPER_MESSAGE }|
        TYPE 'I' DISPLAY LIKE 'E'.
      ELSE.
*       Should Initiate setting Xentry Parts Job data for VSS Order (Header, Job, Items)
        PERFORM SET_XENTRY_DATA_FOR_ORDER USING CREATE_RESPONSE_SUCCESS.

*       A New XHPJS Job &1 Is Created And Linked To VSS Order &2
*       MESSAGE S016(ZXHPJS) WITH CREATE_RESPONSE_SUCCESS-JOB_ID CREATE_RESPONSE_SUCCESS-ORDER-DMS_EXTERNAL_ID.
        GO_ORDER->MO_BAL->ADD_SYMESSAGE( ).
        GO_ORDER->MO_BAL->SAVE( ).
      ENDIF.
    ELSE.
      RAISE VIN_OR_LICENSE_PLATE_EMPTY.
    ENDIF.
  ELSE.
    RAISE ORDER_NOT_SELECTED.
  ENDIF.

ENDFUNCTION.
