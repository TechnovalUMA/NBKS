class ZCL_WTY_PROCESS_I01 definition
  public
  final
  create public .

public section.

  types:
    BEGIN OF ty_claims,
        order   TYPE vbeln,
        jobno   TYPE /dbe/jobnr,
        clmno   TYPE wty_clmno,
        clmty   TYPE wty_clmty,
        refdt   TYPE wty_refdt,
        refno   TYPE wty_refno,
        astate  TYPE wty_astate,
        message TYPE comment_alv,
      END OF ty_claims .
  types:
    ty_t_claims TYPE TABLE OF ty_claims .
  types:
    BEGIN OF ty_tab,
        line TYPE string,
      END OF ty_tab .
  types:
    ty_t_tab  TYPE TABLE OF ty_tab .
  types:
    ty_t_data TYPE TABLE OF string .

  data GS_INPUTS type ZWTY_PROCESS_I01_INPUTS_S .
  data GT_FILE type TY_T_TAB .
  data GT_DATA type TY_T_DATA .

  methods CONSTRUCTOR .
  methods M_PROCESS
    importing
      !IS_INPUTS type ZWTY_PROCESS_I01_INPUTS_S .
  methods M_READ_ORDER
    importing
      !IV_VBELN type /DBE/VBELN_VA
    exporting
      !EO_ORDER type ref to /DBE/CL_ORDER .
  methods M_DISPLAY
    changing
      !CT_CLAIMS type TY_T_CLAIMS .
  methods M_FILL_CLAIMS
    importing
      !IO_ORDER type ref to /DBE/CL_ORDER
      !IT_CLAIMS type TY_T_CLAIMS .
  methods POST_I01_FILE
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      !COUNTRY_CODE type STRING default '00000'
      !DEALER_CODE type STRING default '80701'
      !LANGUAGE type STRING default 'en'
    exporting
      !RESPONSE_SUCCESS type STRING
      !RESPONSE_ERROR type STRING .
  methods READ_FILE
    exporting
      !FILE_CONTENT type XSTRING
      !FILE_LENGTH type I .
  methods GET_I01_BY_UUID
    importing
      value(COMPANY_CODE) type BUKRS default '2150'
      value(SERVER) type ZXP_DE_SERVER default 'PREPROD'
      !COUNTRY_CODE type STRING default '00000'
      !DEALER_CODE type STRING default '80701'
      !LANGUAGE type STRING default 'en'
      !UUID type STRING
    exporting
      !RESPONSE_SUCCESS type STRING
      !RESPONSE_ERROR type STRING .
  methods M_FETCH_DATA
    exporting
      !ET_CLAIMS type TY_T_CLAIMS .
  methods M_READ_CLAIMS_FOR_ORDER
    importing
      !IV_VBELN type VBELN
    exporting
      !ET_PNWTYH type WTY_PNWTYH_DIA_TAB
      !ET_PNWTYV type WTY_PNWTYV_DIA_TAB
      !ET_PVWTY type WTY_PVWTY_DIA_TAB .
  methods M_PREPARE_I01
    importing
      !IT_CLAIMS type TY_T_CLAIMS .
  methods M_READ_CLAIM
    importing
      !IV_BUFFER_READ type C default PWTY_FALSE
      !IV_LOCK_FLG type C default PWTY_FALSE
      !IV_WITH_PARTNER type C default PWTY_FALSE
      !IV_WITH_LONG_TEXTS type C default PWTY_FALSE
      !IV_WITH_CUSTOMIZING type C default PWTY_FALSE
      !IV_WITH_NODE_TEXT type C default PWTY_TRUE
      !IV_WITH_MESS_LOG type C default PWTY_FALSE
      !IV_WITH_PRICING type C default PWTY_TRUE
      !IV_WITH_BADI type C default PWTY_TRUE
      !IV_CLMNO type WTY_CLMNO optional
      !IV_PNGUID type WTY_PNGUID optional
    exporting
      !ET_PNWTYH type WTY_PNWTYH_DIA_TAB
      !ET_PNWTYV type WTY_PNWTYV_DIA_TAB
      !ET_PVWTY type WTY_PVWTY_DIA_TAB
      !ET_PRWTY type PRWTY_TAB
      !ET_PARTNER type WTY_PARTNER_BUFFER_TAB
      !ET_TEXT_LINES type TLINETAB
      !ET_TEXTS type WTY_TEXTS_TAB
      !ET_CWTY001T type CWTY001T_TAB
      !ET_CWTY003T type CWTY003T_TAB
      !ET_CWTY001 type CWTY001_TAB
      !ET_CWTYA05 type CWTYA05_TAB
      !ET_CWTYA05T type CWTYA05T_TAB
      !EV_ERROR type XFELD .
  methods M_CLAIM_MAINTAIN
    importing
      !IV_HEADER_GUID type WTY_GUID
      !IV_VERSION_GUID type WTY_GUID
      !IV_ITEM_GUID type WTY_GUID optional
      !IT_ITEM_GUID type WTY_GUIDLIST_TAB
      !IV_FCODE type SYUCOMM
      !IT_PNWTYH_DIA type WTY_PNWTYH_DIA_TAB
      !IT_PNWTYV_DIA type WTY_PNWTYV_DIA_TAB optional
      !IT_PVWTY_DIA type WTY_PVWTY_DIA_TAB optional
      !IT_PVWTY_VERSION_DIA type WTY_PVWTY_DIA_TAB optional
      !IV_STATUS_MODE type PWTY_GUI_STATUS-MODE optional
      !IT_TEXTS type WTY_TEXTS_TAB optional
      !IV_SPRAS type SYLANGU optional
      !IT_COUNTER type WTY_RIFLTCOUN_TAB optional
      !IT_WTYV_IMRG_DIA type WTYV_IMRG_DIA_TAB
      !IT_PRWTY type PRWTY_TAB optional
      !IT_WTY_PARTNER type WTY_PARTNER_T optional
    exporting
      !EV_CHANGE type FLAG
      !EV_CHANGE_CLAIM_DATA type FLAG
      value(ET_WTYV_IMRG_DIA_NEW) type WTYV_IMRG_DIA_TAB
      !EV_ERROR type XFELD .
  methods M_READ_CLAIM_BUFFER
    importing
      !IV_WITH_PARTNER type C default PWTY_FALSE
      !IV_WITH_LONG_TEXTS type C default PWTY_FALSE
      !IV_HEADER_GUID type WTY_PNGUID optional
      !IV_CLMNO type WTY_CLMNO optional
    exporting
      !ES_PNWTYH_DIA type WTY_PNWTYH_DIA
      !ET_PNWTYV_DIA type WTY_PNWTYV_DIA_TAB
      !ET_PVWTY_DIA type WTY_PVWTY_DIA_TAB
      !ET_PRWTY type PRWTY_TAB
      !ET_PARTNER type WTY_PARTNER_BUFFER_TAB
      !ET_TEXTS type WTY_TEXTS_TAB
      !ET_COUNTER type WTY_RIFLTCOUN_TAB
      !ET_WTYV_IMRG_DIA type WTYV_IMRG_DIA_TAB
      !ET_COUNTER_VERS type PWTY_VERS_RIFLTCOUN_TAB
      !ET_WTY_PARTNER type WTY_PARTNER_T
      !EV_ERROR type XFELD .
  methods M_SAVE_CLAIM
    importing
      !IV_HEADER_GUID type WTY_PNGUID optional
    exporting
      !EV_ERROR type XFELD .
  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA mv_country TYPE char5 .
    DATA mv_dealer TYPE char5 .
    DATA mv_date TYPE datum .
    DATA mv_time TYPE uzeit .
ENDCLASS.



CLASS ZCL_WTY_PROCESS_I01 IMPLEMENTATION.


  METHOD constructor.

    SELECT SINGLE low FROM tvarvc INTO :
      mv_country WHERE name = 'ZWTY_COUNTRY',
      mv_dealer WHERE name = 'ZWTY_DEALER'.

  ENDMETHOD.


  METHOD get_i01_by_uuid.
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
    TYPES:
      BEGIN OF ty_status_details,
        import_timestamp           TYPE string,
        numbr_of_claims_created    TYPE string,
        number_of_claims_delivered TYPE string,
        number_of_claims_failed    TYPE string,
        state                      TYPE string,
        volume_id                  TYPE string,
      END   OF ty_status_details,
      tt_status_details TYPE TABLE OF ty_status_details WITH DEFAULT KEY,

      BEGIN OF ty_get_i01,
        country_code   TYPE string,
        dealer_code    TYPE string,
        status_details TYPE tt_status_details,
        uuid           TYPE string,
      END   OF ty_get_i01.
    DATA:
      file_content            TYPE xstring,
      file_length             TYPE i,

      lif_http_client         TYPE REF TO if_http_client,

      r_json                  TYPE string,
      ev_token_type           TYPE string,
      ev_access_token         TYPE string,

      lv_content_length_value TYPE i,
      lv_code                 TYPE i,
      lv_reason               TYPE string,
      lv_state_filters        TYPE string,
      lv_dummy                TYPE c,
      lo_authenticate         TYPE REF TO zcl_xp_authenticate,
      lo_database             TYPE REF TO zcl_xp_database,
      get_i01_response        TYPE ty_get_i01.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    CREATE OBJECT lo_authenticate.
    lo_database = zcl_xp_database=>get_instance( ).

    lo_authenticate->login(
      EXPORTING
        iv_company_code = company_code
        iv_server       = server
      IMPORTING
        ev_token_type   = ev_token_type
        ev_access_token = ev_access_token
    ).
*
    lif_http_client = zcl_xp_http_client=>get_instance(
      EXPORTING
        is_api          = VALUE #(
                                    server       = 'PREPROD'
                                    api_resource = 'JOB'
                                    crud_type    = 'GET'
                                    by_id        = ''
                                    action       = ''
                                    url          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claims/i01/:uuid|
        )
        it_parameters   = VALUE #(
                                    ( name = ':uuid'       value = uuid )
                                    ( name = 'countryCode' value = country_code )
                                    ( name = 'dealerCode'  value = dealer_code )
                                    ( name = 'language'    value = language )
        )
        iv_token        = ev_access_token
      CHANGING
        io_database     = lo_database                " XJS: SAP Database Query
    ).

    lif_http_client->request->set_header_fields(
      fields = VALUE #(
                        ( name = 'accept'        value = '*/*' )
                        ( name = 'Content-Type'  value = '' )
     )
    ).
*& -------------------------------------------------------------------------- *
    DATA: lt_formfields TYPE tihttpnvp.
    lif_http_client->request->get_form_fields_cs(
      CHANGING
        fields = lt_formfields                 " Form fields
    ).

    DATA: lt_headerfields TYPE tihttpnvp.
    lif_http_client->request->get_header_fields(
      CHANGING
        fields = lt_headerfields               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    lif_http_client->send(
      EXPORTING
        timeout                    = if_http_client=>co_timeout_infinite   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        http_communication_failure = 1                                     " Communication Error
        http_invalid_state         = 2                                     " Invalid state
        http_processing_failed     = 3                                     " Error when processing method
        http_invalid_timeout       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    lif_http_client->receive(
      EXCEPTIONS
        http_communication_failure = 1                   " Communication Error
        http_invalid_state         = 2                   " Invalid state
        http_processing_failed     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
*& -------------------------------------------------------------------------- *
    lif_http_client->response->get_status(
      IMPORTING
        code   = lv_code                                 " HTTP Status Code
        reason = lv_reason                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    IF sy-uname = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(lv_cbin) = lif_http_client->response->get_cdata( ).
*& -------------------------------------------------------------------------- *
    DATA(lv_code_s) = CONV string( lv_code ).
    CASE lv_code_s+0(1).
      WHEN '2'.                                        " Successful
        /ui2/cl_json=>deserialize( EXPORTING json             = lif_http_client->response->get_cdata( )
                                             pretty_name      = /ui2/cl_json=>pretty_mode-camel_case
                                             assoc_arrays     = abap_true
                                             assoc_arrays_opt = abap_true
                                   CHANGING  data             = get_i01_response ).

        zcl_xp_http_client=>display_response( iv_data = CONV string( lif_http_client->response->get_cdata( ) ) ).
      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /ui2/cl_json=>deserialize( EXPORTING json        = lif_http_client->response->get_cdata( )
                                             pretty_name = /ui2/cl_json=>pretty_mode-camel_case
                                   CHANGING  data        = response_error ).

        zcl_xp_http_client=>display_response( iv_data = CONV string( lif_http_client->response->get_cdata( ) ) ).
      WHEN '5'.                                        " Internal server error or technical error
        /ui2/cl_json=>deserialize( EXPORTING json        = lif_http_client->response->get_cdata( )
                                             pretty_name = /ui2/cl_json=>pretty_mode-camel_case
                                   CHANGING  data        = response_error ).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(lv_url)       = lif_http_client->create_abs_url( ).
    DATA(lv_uri_pcre) = COND #( WHEN line_exists( lt_headerfields[ name = '~request_uri' ] ) THEN lt_headerfields[ name = '~request_uri' ]-value ).

    REPLACE ALL OCCURRENCES OF PCRE lv_uri_pcre IN lv_url WITH ''.

    lo_database->log_api_call(
      iv_log = VALUE #(
                        company_code       = company_code
                        server             = server
                        application_type   = 'CLAIMS'
                        log_date           = sy-datum
                        log_time           = sy-uzeit
                        log_level          = COND #( WHEN lv_code_s+0(1) = '2' THEN 'INFO'
                                                     WHEN lv_code_s+0(1) = '4' OR lv_code_s+0(1) = '5' THEN 'ERROR'
                                                   )
                        http_method        = COND #( WHEN line_exists( lt_headerfields[ name = '~request_method' ] ) THEN lt_headerfields[ name = '~request_method' ]-value )
                        request_uri        = COND #( WHEN line_exists( lt_headerfields[ name = '~request_uri' ]    ) THEN lt_headerfields[ name = '~request_uri' ]-value )
                        service_name       = lv_url
                        request_headers    = /ui2/cl_json=>serialize( data = lt_headerfields pretty_name = /ui2/cl_json=>pretty_mode-camel_case )
                        request_parameters = /ui2/cl_json=>serialize( data = lt_formfields   pretty_name = /ui2/cl_json=>pretty_mode-camel_case )
                        request_body       = lif_http_client->request->get_cdata( )
                        response_body      = lif_http_client->response->get_cdata( )
                        status_code        = lv_code
                        log_timestamp      = xco_cp=>sy->moment( xco_cp_time=>time_zone->user )->as( xco_cp_time=>format->iso_8601_extended )->value
                        created_by         = sy-uname
                    )
    ).
*& -------------------------------------------------------------------------- *
    lif_http_client->close(
      EXCEPTIONS
        http_invalid_state = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_dummy.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD m_display.

    DATA: lo_salv TYPE REF TO cl_salv_table.

    TRY.
        CALL METHOD cl_salv_table=>factory
          IMPORTING
            r_salv_table = lo_salv
          CHANGING
            t_table      = ct_claims.
      CATCH cx_salv_msg.
    ENDTRY.

    lo_salv->get_display_settings( )->set_striped_pattern( if_salv_c_bool_sap=>true ).
    lo_salv->get_functions( )->set_all( abap_true ).

    lo_salv->display( ).
  ENDMETHOD.


  METHOD m_fetch_data.

    DATA(lt_claims) = et_claims.

    SELECT o~vbeln AS order,
           j~jobnr AS jobno
      FROM /dbe/vbak_db AS o
      INNER JOIN /dbe/job AS j
      ON j~vbeln = o~vbeln
      INTO TABLE @DATA(lt_orders)
      WHERE o~vbeln IN @gs_inputs-order
        AND j~jobnr IN @gs_inputs-jobnr.
    DELETE lt_orders WHERE jobno = '000000'.
    IF lt_orders IS NOT INITIAL.
      SORT lt_orders BY order jobno.

      LOOP AT lt_orders INTO DATA(ls_orders).

        AT NEW order.
          m_read_order(
            EXPORTING
              iv_vbeln = ls_orders-order          " VSS Order Number
            IMPORTING
              eo_order = DATA(lo_order)                 " VSS Order
          ).

          m_read_claims_for_order(
            EXPORTING
              iv_vbeln  = ls_orders-order                 " Sales and Distribution Document Number
            IMPORTING
              et_pnwtyh = DATA(lt_pnwtyh)                 " Dialog Table Header
              et_pnwtyv = DATA(lt_pnwtyv)                 " Dialog Table Version
              et_pvwty  = DATA(lt_pvwty)                 " Dialog Table Item
          ).

        ENDAT.

        LOOP AT lt_pvwty INTO DATA(ls_pvwty) WHERE z_seq_no = ls_orders-jobno+3(3).

          READ TABLE lt_pnwtyv INTO DATA(ls_pnwtyv) WITH KEY pnguid = ls_pvwty-version_guid
                                                             kateg = 'OV'.
          IF sy-subrc EQ 0.

            LOOP AT lt_pnwtyh INTO DATA(ls_pnwtyh)
                              WHERE pnguid = ls_pnwtyv-header_guid
                                AND clmty IN gs_inputs-clmty
                                AND clmno IN gs_inputs-clmno
                                AND astate IN gs_inputs-astate
                                AND refdt IN gs_inputs-clmdt.

              lt_claims = VALUE #( BASE lt_claims
                                    (
                                      order   = ls_orders-order
                                      jobno   = ls_orders-jobno
                                      clmno   = ls_pnwtyh-clmno
                                      clmty   = ls_pnwtyh-clmty
                                      refdt   = ls_pnwtyh-refdt
                                      refno   = ls_pnwtyh-refno
                                      astate  = ls_pnwtyh-astate
                                    )
                                  ).
            ENDLOOP.

          ENDIF.

        ENDLOOP.

        AT END OF order.

          IF lo_order->mt_warranty_db IS NOT INITIAL.
            READ TABLE lo_order->mt_warranty_db INTO DATA(ls_wty) WITH KEY kateg = abap_false.
            IF sy-subrc EQ 0.
              LOOP AT lt_claims ASSIGNING FIELD-SYMBOL(<lfs_claims>).
                <lfs_claims>-message = |Unclaimed warranty cases are existing in VSS order { ls_orders-order }|.
              ENDLOOP.
            ENDIF.
          ENDIF.

          APPEND LINES OF lt_claims TO et_claims.
          CLEAR :
            lt_claims[],
            lo_order.
        ENDAT.

      ENDLOOP.
    ENDIF.

    SORT et_claims BY order jobno clmno.
    DELETE ADJACENT DUPLICATES FROM et_claims
              COMPARING order jobno clmno.

    m_prepare_i01( it_claims = et_claims ).

    post_i01_file(
      EXPORTING
        company_code     = '2150'           " Company Code
        server           = 'PREPROD'        " Server
        country_code     = '00000'
        dealer_code      = '80701'
        language         = 'en'
      IMPORTING
        response_success =  DATA(lv_res_suc)
        response_error   =  DATA(lv_res_err)
    ).

    CHECK lv_res_err IS INITIAL.

    DATA :
      lt_item_guid     TYPE wty_guidlist_tab,
      lt_wtyv_imrg_dia TYPE wtyv_imrg_dia_tab.

    LOOP AT et_claims ASSIGNING FIELD-SYMBOL(<lfs_claim>).

      m_read_claims_for_order(
        EXPORTING
          iv_vbeln  = <lfs_claim>-order                 " Sales and Distribution Document Number
        IMPORTING
          et_pnwtyh = DATA(lt_pnwtyh_ord)                 " Dialog Table Header
          et_pnwtyv = DATA(lt_pnwtyv_ord)                 " Dialog Table Version
          et_pvwty  = DATA(lt_pvwty_ord)                 " Dialog Table Item
      ).

      READ TABLE lt_pnwtyh_ord ASSIGNING FIELD-SYMBOL(<lfs_pnwtyh_ord>) WITH KEY clmno = <lfs_claim>-clmno.
      IF sy-subrc EQ 0.
        m_read_claim(
          EXPORTING
            iv_with_partner     =   pwty_true
            iv_with_long_texts  =   pwty_true
            iv_with_pricing     =   pwty_true
            iv_with_badi        =   pwty_true
            iv_clmno            =   <lfs_pnwtyh_ord>-clmno                " Number of Warranty Claim
            iv_pnguid           =   <lfs_pnwtyh_ord>-pnguid                " Internal Number of iPPE Node
          IMPORTING
            et_pnwtyh           =  DATA(lt_pnwtyh_clm)                " Dialog Table Header
            et_pnwtyv           =  DATA(lt_pnwtyv_clm)                " Dialog Table Version
            et_pvwty            =  DATA(lt_pvwty_clm)                " Dialog Table Item
            et_partner          =  DATA(lt_partner_clm)                " Table Type WTY_PARTNER_BUFFER
            et_texts            =  DATA(lt_texts_clm)                " Table with Long Texts for Warranty Claim
            ev_error            =  DATA(lv_error_read)                " Checkbox
        ).

        DATA(lv_hguid) = VALUE #( lt_pnwtyh_clm[ 1 ]-pnguid OPTIONAL ).
        DATA(lv_vguid) = VALUE #( lt_pnwtyv_clm[ 1 ]-pnguid OPTIONAL ).
        DATA(lv_iguid) = VALUE #( lt_pvwty_clm[ 1 ]-pvguid OPTIONAL ).

        m_read_claim_buffer(
          EXPORTING
            iv_with_partner    = pwty_true
            iv_with_long_texts = pwty_true
            iv_header_guid     = lv_hguid                 " Internal Number of iPPE Node
            iv_clmno           = <lfs_pnwtyh_ord>-clmno                 " Number of Warranty Claim
          IMPORTING
            es_pnwtyh_dia      = DATA(ls_pnwtyh_old)                 " Dialog Table Header
            et_pnwtyv_dia      = DATA(lt_pnwtyv_old)                 " Dialog Table Version
            et_pvwty_dia       = DATA(lt_pvwty_old)                 " Dialog Table Item
            et_prwty           = DATA(lt_prwty_old)                " List of Prelids
            et_partner         = DATA(lt_partner_old)                 " Table Type WTY_PARTNER_BUFFER
            et_texts           = DATA(lt_texts_old)                 " Table with Long Texts for Warranty Claim
            et_counter         = DATA(lt_counter_old)                 " TABLE TYPE FOR WTY_RIFLTCOUN
            et_wtyv_imrg_dia   = DATA(lt_wtyv_imrg_old)                 " Table Type for PNWTYV_MRG_DYN
            et_counter_vers    = DATA(lt_counter_vers_old)                 " TABLE TYPE FOR WTY_RIFLTCOUN
            et_wty_partner     = DATA(lt_wty_partner_old)                 " WTY_PARTNER_DYNPRO
            ev_error = DATA(lv_error_read_buffer)
            ).
        IF lv_error_read_buffer IS INITIAL.
          IF lv_hguid IS NOT INITIAL AND lv_vguid IS NOT INITIAL.

            CLEAR :
              lt_item_guid[],
              lt_wtyv_imrg_dia[],
              lv_iguid.

            m_claim_maintain(
              EXPORTING
                iv_header_guid       = lv_hguid                    " GUID Warranty Claim
                iv_version_guid      = lv_vguid                    " GUID Warranty Claim
                iv_item_guid         = lv_iguid                    " GUID Warranty Claim
                it_item_guid         = lt_item_guid                 " Table Type for WTY_GUIDLIST
                iv_fcode             = 'A870'                 " Function Code
                it_pnwtyh_dia        = lt_pnwtyh_clm                 " Dialog Table Header
                it_pnwtyv_dia        = lt_pnwtyv_clm                 " Dialog Table Version
                it_pvwty_dia         = lt_pvwty_clm                 " Dialog Table Item
                it_pvwty_version_dia = lt_pvwty_clm                 " Dialog Table Item
                iv_status_mode       = 'U'
*            it_texts             =                  " Table with Long Texts for Warranty Claim
*            iv_spras             =                  " Language Key
                it_wtyv_imrg_dia     = lt_wtyv_imrg_dia                 " Table Type WTYV_IMRG_DIA
                it_wty_partner       =  lt_wty_partner_old                " Table Type for WTY_PARTNER_TAB
              IMPORTING
                ev_change            = DATA(lv_change)                 " General Flag
                ev_change_claim_data = DATA(lv_change_claim_data)                 " General Flag
                et_wtyv_imrg_dia_new = DATA(lt_wtyv_imrg_dia_new)                 " Table Type WTYV_IMRG_DIA
                ev_error             =  DATA(lv_error_copy)                " Checkbox
                    ).

            IF lv_error_copy IS INITIAL.
              CLEAR :
                lv_error_copy.

              m_read_claim_buffer(
                EXPORTING
                  iv_with_partner    = pwty_true       " Read Partner for Claim 'X' Yes
                    iv_with_long_texts = pwty_true       " Read Texts for Claim
                    iv_header_guid     = lv_hguid                 " Internal Identification for Warranty Header
                    iv_clmno           = <lfs_pnwtyh_ord>-clmno                 " Claim number
                  IMPORTING
                    es_pnwtyh_dia      = DATA(ls_pnwtyh_new)                 " Dialog Table Header
                    et_pnwtyv_dia      = DATA(lt_pnwtyv_new)                 " Dialog Table Version
                    et_pvwty_dia       = DATA(lt_pvwty_new)                 " Dialog Table Item
                    et_prwty           = DATA(lt_prwty_new)                " List of Prelids
                    et_partner         = DATA(lt_partner_new)                 " Table Type WTY_PARTNER_BUFFER
                    et_texts           = DATA(lt_texts_new)                 " Table with Long Texts for Warranty Claim
                    et_counter         = DATA(lt_counter_new)                 " TABLE TYPE FOR WTY_RIFLTCOUN
                    et_wtyv_imrg_dia   = DATA(lt_wtyv_imrg_new)                 " Table Type for PNWTYV_MRG_DYN
                    et_counter_vers    = DATA(lt_counter_vers_new)                 " TABLE TYPE FOR WTY_RIFLTCOUN
                    et_wty_partner     = DATA(lt_wty_partner_new)                 " WTY_PARTNER_DYNPRO
                    ev_error = lv_error_read_buffer
                  ).

              IF lv_error_read_buffer IS INITIAL.

                CLEAR :
                 lv_iguid,
                 lt_pnwtyh_clm[].

                APPEND ls_pnwtyh_new TO lt_pnwtyh_clm.

                m_claim_maintain(
                  EXPORTING
                    iv_header_guid       = lv_hguid                  " GUID Warranty Claim
                    iv_version_guid      = lv_vguid                 " GUID Warranty Claim
                    iv_item_guid         = lv_iguid                " GUID Warranty Claim
                    it_item_guid         = lt_item_guid                 " Table Type for WTY_GUIDLIST
                    iv_fcode             = 'SAVE'                 " Function Code
                    it_pnwtyh_dia        = lt_pnwtyh_clm                 " Dialog Table Header
                    it_pnwtyv_dia        = lt_pnwtyv_new                 " Dialog Table Version
                    it_pvwty_dia         = lt_pvwty_new                 " Dialog Table Item
                    it_pvwty_version_dia = lt_pvwty_new                 " Dialog Table Item
                    iv_status_mode       = 'U'
                    it_texts             = lt_texts_new                 " Table with Long Texts for Warranty Claim
*            iv_spras             = 'E'                 " Language Key
*            it_counter           =                  " TABLE TYPE FOR WTY_RIFLTCOUN
                    it_wtyv_imrg_dia     = lt_wtyv_imrg_dia_new                 " Table Type WTYV_IMRG_DIA
*            it_prwty             =                  " Table Type Warranty Claim (Relationship)
                    it_wty_partner       =  lt_wty_partner_new                " Table Type for WTY_PARTNER_TAB
                  IMPORTING
                    ev_change            = DATA(lv_change_save)                 " General Flag
                    ev_change_claim_data = DATA(lv_change_claim_data_save)                 " General Flag
                    et_wtyv_imrg_dia_new = DATA(lt_wtyv_imrg_dia_new_save)                 " Table Type WTYV_IMRG_DIA
                    ev_error             =  DATA(lv_error_copy_save)                " Checkbox
                        ).

                IF lv_error_copy_save IS INITIAL.
                  m_save_claim(
                    EXPORTING
                      iv_header_guid = lv_hguid                " Internal Number of iPPE Node
                    IMPORTING
                      ev_error       = DATA(lv_save_complete)                 " Checkbox

                  ).

                  IF lv_save_complete IS INITIAL.
                    <lfs_claim>-astate = 'B010'.
                    <lfs_claim>-message = 'Claim sent to reimburser'.
                  ENDIF.
                ENDIF.

              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.

      CLEAR :
        lt_pnwtyh_ord[],
        lt_pnwtyv_ord[],
        lt_pvwty_ord[],

        lt_pnwtyh_clm[],
        lt_pnwtyv_clm[],
        lt_pvwty_clm[],
        lt_partner_clm[],
        lt_texts_clm[],
        lv_error_read,
        lt_item_guid[].

    ENDLOOP.

  ENDMETHOD.


  METHOD m_fill_claims.

    DATA :
      ls_hdr_s        TYPE zwty_i01_header_s,
      ls_claim        TYPE ty_claims,

      lt_damage       TYPE zwty_i01_damage_position_tt,
      ls_damage       TYPE zwty_i01_damage_position_s,

      ls_repl         TYPE zwty_i01_damage_repl_info_s,

      lt_opr          TYPE zwty_i01_operation_position_tt,
      ls_opr          TYPE zwty_i01_operation_position_s,

      lt_part         TYPE zwty_i01_part_position_tt,
      ls_part         TYPE zwty_i01_part_position_s,

      lt_sub          TYPE zwty_i01_sublet_position_tt,
      ls_sub          TYPE zwty_i01_sublet_position_s,

      lv_count        TYPE i,
      lv_damage_count TYPE i,
      lv_wty_count    TYPE i.

    SELECT SINGLE * FROM vlcvehicle INTO @DATA(ls_vlcveh)
        WHERE vguid EQ @io_order->ms_vbak_db-vguid.

    SELECT SINGLE * FROM kna1 INTO @DATA(ls_kna1)
        WHERE kunnr EQ @io_order->ms_vbak_db-kunnr.

    lv_count = lv_count + 1.
    ls_hdr_s = VALUE #( eva_user          = sy-uname
                        req_id            = lv_count
                        request_response  = 'Request'
                        app_source        = 'VSS'
                        app_destination   = 'EVA'
                        out_date          = sy-datum
                        out_time          = sy-uzeit
                        dealer_code       = ''
                        market            = ''

                        claim_control-claim_entry_flag = '1'    "2 Or 3???
                        claim_control-claim_save_flag = ''

                        claim-dealer_claim_number   = ''
                        claim-eva_claim_number      = ''
                        claim-dms_claim_number      = ''
                        claim-whc                   = 'WDC'

                        claim-fin                   = ls_vlcveh-vhvin
                        claim-vin                   = ls_vlcveh-vhvin
                        claim-registration_number   = ls_vlcveh-/dbe/licext
                        claim-first_reg_date        = ls_vlcveh-immatdate
                        claim-mileage               = ls_vlcveh-pcount
                        claim-mileage_ind           = ls_vlcveh-pcount_u

                        claim-repair_date           = io_order->ms_vbak_db-audat
                        claim-regularly_maintained        = ''
                        claim-no_first_reg_date_ind = COND #( WHEN ls_vlcveh-immatdate IS NOT INITIAL THEN abap_false
                                                              ELSE abap_true )
                        claim-customer_name         = ls_kna1-name1
                        claim-indicator_aw_hours    = '1'
                        claim-claim_currency_id     = io_order->ms_vbak_db-waerk

                        claim-taxi                      = ''
                        claim-claim_text                = ''
                        claim-row_retailer_dealer       = ''
                        claim-row_retailer_claim_number = ''

                      ).

    LOOP AT io_order->mt_job_db INTO DATA(ls_job).
      lv_damage_count = lv_damage_count + 1.

      ls_damage = VALUE #(    damage_seq_number = lv_damage_count
                              auth_number = lv_damage_count
                              repair_order_line_number = ''
                              warranty_type = ls_job-z_wty_type
                              damage_code = ls_job-z_dmg_code
                              damage_text = ls_job-z_dmg_text
                              repair_type = ''
                              damage_dealer_text = ls_job-descr1
                              dsa = ''
                           ).


      ls_repl = VALUE #( replaced_part_number = ls_job-z_rplcd_part
                         replaced_by_dealer = ls_job-z_rplcd_by
                         installation_date = ls_job-z_rplcd_dt
                         installation_mileage = ls_job-z_rplcd_mil
                       ).

      IF io_order->mt_warranty_com IS NOT INITIAL.
        SELECT * FROM pnwtyh INTO TABLE @DATA(lt_wty_hdr)
          FOR ALL ENTRIES IN @io_order->mt_warranty_com
          WHERE /dbe/guid = @io_order->mt_warranty_com-guid
          AND /dbe/jobnr = @ls_job-jobnr.
        IF sy-subrc EQ 0.
          SELECT * FROM pnwtyv INTO TABLE @DATA(lt_wty_ver)
            FOR ALL ENTRIES IN @lt_wty_hdr
            WHERE kateg = 'OV'
              AND header_guid = @lt_wty_hdr-pnguid.
          IF sy-subrc EQ 0.
            SELECT * FROM pvwty INTO TABLE @DATA(lt_wty_itm)
              FOR ALL ENTRIES IN @lt_wty_ver
              WHERE version_guid = @lt_wty_ver-pnguid.
          ENDIF.
        ENDIF.
      ENDIF.
**      FR???
      LOOP AT lt_wty_itm INTO DATA(ls_wty).

        lv_wty_count = lv_wty_count + 1.

        CASE ls_wty-poskt.
          WHEN 'FR'.
            ls_opr = VALUE #( seq_number    = lv_wty_count
                              op_code       = ls_wty-itmno
                              working_units = ls_wty-quant
                              main_operation_code = COND #( WHEN ls_wty-causp = 'X' THEN abap_true
                                                            ELSE abap_false )
                              price_group = '01'
                              amount_labour_gross = ls_wty-valov
                              operation_text  = ls_wty-pvtxt
                            ).
            APPEND ls_opr TO lt_opr.
            CLEAR ls_opr.

          WHEN 'MAT'.
            ls_part = VALUE #( seq_number = lv_wty_count
                                quantity = ls_wty-quant
                                part_number = ls_wty-itmno
                                damage_causing_part = COND #( WHEN ls_wty-causp = 'X' THEN abap_true
                                                                                            ELSE abap_false )
                                retail_price_amount = ls_wty-valov
                                express = ''
*PARTS_TEXT
*FTL_BYPASS
*BREAKDOWN_INDICATOR
                              ).
            APPEND ls_part TO lt_part.
            CLEAR ls_part.

          WHEN 'SUBL'.
            ls_sub = VALUE #( seq_number = lv_wty_count
                              sublet_code = '005'
                              sublet_amount_net = ls_wty-valov
                             ).
            APPEND ls_sub TO lt_sub.
            CLEAR ls_sub.
        ENDCASE.

      ENDLOOP.

      ls_damage-damage_replacement_info = ls_repl.
      ls_damage-operation_position[] = lt_opr[].
      ls_damage-part_position[] = lt_part[].
      ls_damage-sublet_position = lt_sub[].

      APPEND ls_damage TO lt_damage.
      CLEAR :
      ls_repl,
      ls_damage.

    ENDLOOP.
    ls_hdr_s-claim-damage_position[] = lt_damage[].


  ENDMETHOD.


  METHOD m_prepare_i01.
    DATA:
      lv_job_cnt     TYPE i,
      lv_itm_cnt     TYPE i,

      ls_rt_key_init TYPE zwty_i02_rectyp_key_s,

      ls_rt_01       TYPE zwty_i01_rectyp_01_s,
      ls_rt_10       TYPE zwty_i01_rectyp_10_s,

      ls_rt_20       TYPE zwty_i01_rectyp_20_s,
      lt_rt_20       TYPE TABLE OF zwty_i01_rectyp_20_s,

      ls_rt_22       TYPE zwty_i01_rectyp_22_s,
      lt_rt_22       TYPE TABLE OF zwty_i01_rectyp_22_s,

      ls_rt_28       TYPE zwty_i01_rectyp_28_s,
      lt_rt_28       TYPE TABLE OF zwty_i01_rectyp_28_s,

      ls_rt_50       TYPE zwty_i01_rectyp_50_s,
      lt_rt_50       TYPE TABLE OF zwty_i01_rectyp_50_s,

      ls_rt_60       TYPE zwty_i01_rectyp_60_s,
      lt_rt_60       TYPE TABLE OF zwty_i01_rectyp_60_s,

      lt_data        TYPE TABLE OF string.


    ls_rt_key_init = VALUE #( cntry = mv_country
                                dealer = mv_dealer
                               ).

    DATA(lt_claims) = it_claims.
    SORT lt_claims BY order.
    DELETE ADJACENT DUPLICATES FROM lt_claims
                          COMPARING order.

    DATA(lt_jobs) = it_claims.
    SORT lt_jobs BY order jobno.
    DELETE ADJACENT DUPLICATES FROM lt_jobs
                          COMPARING order jobno.

    ls_rt_01-key_flds = ls_rt_key_init.
    ls_rt_01-rectyp = '01'.
    ls_rt_01-flds = VALUE #( currid = 'USD'
                             volnum = sy-datum      "20240301    "TODO working
                             qtyclm = lines( lt_claims )
                             qtydmg = lines( lt_jobs )
                           ).

    LOOP AT lt_claims INTO DATA(ls_claims).

      ls_rt_key_init-dealno = ls_claims-order+3.    " = '0058407'.     "TODO

      m_read_order(
           EXPORTING
             iv_vbeln = ls_claims-order          " VSS Order Number
           IMPORTING
             eo_order = DATA(lo_order)                 " VSS Order
         ).

      m_read_claims_for_order(
        EXPORTING
          iv_vbeln  = ls_claims-order                 " Sales and Distribution Document Number
        IMPORTING
          et_pnwtyh = DATA(lt_pnwtyh)                 " Dialog Table Header
          et_pnwtyv = DATA(lt_pnwtyv)                 " Dialog Table Version
          et_pvwty  = DATA(lt_pvwty)                 " Dialog Table Item
      ).


      SELECT SINGLE * FROM vlcvehicle INTO @DATA(ls_vlcveh)
          WHERE vguid EQ @lo_order->ms_vbak_db-vguid.

      SELECT SINGLE * FROM kna1 INTO @DATA(ls_kna1)
          WHERE kunnr EQ @lo_order->ms_vbak_db-kunnr.

      ls_rt_10-key_flds = ls_rt_key_init.
      ls_rt_10-rectyp = '10'.

      ls_vlcveh-vhvin = 'W1N2543511F072458'. "TODO
      ls_vlcveh-immatdate = '23112023'.       "TODO
      ls_rt_10-flds = VALUE #( BASE ls_rt_10-flds
                                whc       = ls_vlcveh-vhvin+0(3)
                                fin       = ls_vlcveh-vhvin+3
                                vegada    = ls_vlcveh-immatdate
*                                vegada    = "TODO  COND #( WHEN ls_vlcveh-immatdate IS NOT INITIAL
*                                                    THEN |{ ls_vlcveh-immatdate+6(2) }{ ls_vlcveh-immatdate+4(2) }{ ls_vlcveh-immatdate+0(4) }|
*                                                    ELSE 00000000 )
                                milage    = COND #( WHEN ls_vlcveh-pcount IS NOT INITIAL
                                                    THEN ls_vlcveh-pcount
                                                    ELSE 6738 )    "TODO
                                milind    = 0   "todo COND #( WHEN ls_vlcveh-pcount_u = 'KM' THEN 0
                                                "todo    ELSE 2 )
                                repdat    = '18032024' "TODO   "|{ lo_order->ms_vbak_db-audat+6(2) }{ lo_order->ms_vbak_db-audat+4(2) }{ lo_order->ms_vbak_db-audat+0(4) }|
**                                repdat    = '13072025' "TODO working but mileage error faced
                                regmi     = 1
                                mdtyp     = 6
                                custname  = ls_kna1-name1
                                custnum   = ls_kna1-kunnr
                             ).

      CLEAR :
        lv_job_cnt.
      LOOP AT lt_jobs INTO DATA(ls_job) WHERE order = ls_claims-order.

        ls_rt_20-key_flds = ls_rt_key_init.
        ls_rt_20-dseqno = ls_job-jobno+3(3).
        ls_rt_20-rectyp = '20'.

        lv_job_cnt = lv_job_cnt + 1.

        READ TABLE lo_order->mt_job_db INTO DATA(ls_job_db) WITH KEY jobnr = ls_job-jobno.
        IF sy-subrc EQ 0.

          ls_rt_20-flds = VALUE #( BASE ls_rt_20-flds
                                    ordlin = CONV numc3( lv_job_cnt )
                                    kztga = COND #( WHEN ls_job_db-z_wty_type = 1 THEN 1
                                                    ELSE 0 )
                                    dampos = ls_job_db-z_dmg_code
                                    kzdsa = COND #( WHEN ls_job_db-z_wty_type IS INITIAL THEN '0'
                                                    ELSE ls_job_db-z_wty_type )
                                    cshsubl = 0
                                    cshhand = 0
                                    aplabc = 100
                                    appart = 100
                                    apsubl = 100
                                    aphand = 100

                                  ).

        ENDIF.

        DATA(lt_job_tmp) = it_claims.
        DELETE lt_job_tmp WHERE : order <> ls_job-order,
                                  jobno <> ls_job-jobno.

        LOOP AT lt_job_tmp INTO DATA(ls_job_tmp).

          CLEAR :
            lv_itm_cnt.

          READ TABLE lt_pnwtyh INTO DATA(ls_pnwtyh) WITH KEY clmno = ls_job_tmp-clmno.
          IF sy-subrc EQ 0.
            READ TABLE lt_pnwtyv INTO DATA(ls_pnwtyv) WITH KEY header_guid = ls_pnwtyh-pnguid
                                                               kateg = 'OV'.
            IF sy-subrc EQ 0.
              LOOP AT lt_pvwty INTO DATA(ls_pvwty) WHERE version_guid = ls_pnwtyv-pnguid
                                              AND  z_seq_no = ls_job_tmp-jobno+3(3).
                lv_itm_cnt = lv_itm_cnt + 1.
                CASE ls_pvwty-poskt.
                  WHEN 'FR' OR 'FRC'.
                    ls_rt_01-amlabc = ls_rt_01-amlabc + ls_pvwty-valov.

                    ls_rt_50-key_flds = ls_rt_20-key_flds.
                    ls_rt_50-rectyp = '50'.
                    ls_rt_50-lfdnum = CONV numc3( lv_itm_cnt ).

                    ls_rt_50 = VALUE #( BASE ls_rt_50
                                        opcode = '12205501'   "TODO "ls_pvwty-itmno
                                        timedl = ls_pvwty-quant
                                        prcgrp = '01'
                                        labgrs = ls_pvwty-valov
                                        labnet = 0
                                      ).
                    APPEND :
                      ls_rt_50 TO lt_rt_50.

                  WHEN 'MAT' OR 'MATC'.
                    ls_rt_01-ampart = ls_rt_01-ampart + ls_pvwty-valov.

                    ls_rt_60-key_flds = ls_rt_20-key_flds.
                    ls_rt_60-rectyp = '60'.
                    ls_rt_60-lfdnum = CONV numc3( lv_itm_cnt ).

                    ls_rt_60 = VALUE #( BASE ls_rt_60
                                        quant = ls_pvwty-quant
                                        partno = ls_pvwty-itmno
                                        dmgpart = 1
                                        lpbrut = ls_pvwty-valov
                                        dlrhnd = 0
                                        kzexpr = 0
                                      ).
                    APPEND :
                      ls_rt_60 TO lt_rt_60.
                  WHEN OTHERS.
                ENDCASE.

                CLEAR :
                  ls_rt_50,
                  ls_rt_60.

              ENDLOOP.
            ENDIF.
          ENDIF.
        ENDLOOP.

        ls_rt_22-key_flds = ls_rt_20-key_flds.
        ls_rt_22-rectyp = '22'.

        ls_rt_22-flds = VALUE #( BASE ls_rt_22-flds
                                  rpartdesc = ls_job_db-z_rplcd_part
                                  rbydlr = ls_job_db-z_rplcd_by
                                  instdt = ls_job_db-z_rplcd_dt
                                  instmil = ls_job_db-z_rplcd_mil
                                ).

        APPEND :
          ls_rt_20 TO lt_rt_20,
          ls_rt_22 TO lt_rt_22.    "TODO
        CLEAR :
          ls_rt_20,
          ls_rt_22.
      ENDLOOP.

      APPEND :
        ls_rt_10 TO lt_data,
        LINES OF lt_rt_20 TO lt_data,
        LINES OF lt_rt_22 TO lt_data,
        LINES OF lt_rt_50 TO lt_data,
        LINES OF lt_rt_60 TO lt_data.

      CLEAR :
        ls_rt_10.
    ENDLOOP.

    ls_rt_01-amtclm = ls_rt_01-amlabc + ls_rt_01-ampart + ls_rt_01-amsubl + ls_rt_01-amhand.

    INSERT ls_rt_01 INTO lt_data INDEX 1.
    CLEAR : ls_rt_01.

    gt_data = lt_data.

  ENDMETHOD.


  METHOD m_process.

    gs_inputs = CORRESPONDING #( is_inputs ).

* Fetch data
    m_fetch_data(
      IMPORTING
        et_claims = DATA(lt_claims)
    ).

* Dislay output
    m_display(
      CHANGING
        ct_claims = lt_claims
    ).

  ENDMETHOD.


  METHOD m_read_claims_for_order.

    CLEAR :
      et_pnwtyh[],
      et_pnwtyv[],
      et_pvwty[].

    CALL FUNCTION '/DBE/WTY_GET_CLAIMS_FOR_ORDER'
      EXPORTING
        iv_vbeln  = iv_vbeln
      IMPORTING
        et_pnwtyh = et_pnwtyh
        et_pnwtyv = et_pnwtyv
        et_pvwty  = et_pvwty.

  ENDMETHOD.


  METHOD m_read_order.

*        Instantiate the Order Interface.
*       -> local declaration
    DATA: lo_order          TYPE REF TO /dbe/cl_order,
          ls_dialog_control TYPE  /dbe/oe_dialog_control,
          lt_return         TYPE bapiret2_t.

    ls_dialog_control-actvt  = /dbe/cl_order_engine=>c_actvt_display.
*          LS_DIALOG_CONTROL-ACTVT  = /DBE/CL_ORDER_ENGINE=>C_ACTVT_CHANGE.
    ls_dialog_control-dialog = abap_false.

    CALL FUNCTION '/DBE/OE_MAIN_GET'
      EXPORTING
        iv_vbeln          = CONV /dbe/vbeln_va( |{ iv_vbeln ALPHA = IN WIDTH = 10 }| )
        is_dialog_control = ls_dialog_control
      IMPORTING
        eo_order          = eo_order
      TABLES
        et_return         = lt_return
      EXCEPTIONS
        internal_error    = 1
        nothing_selected  = 2
        action_error      = 3
        OTHERS            = 4.
    IF sy-subrc <> 0.
      lt_return = lo_order->bal_export( ).
      RAISE EXCEPTION TYPE /dbe/cx_oe_internal_error.
    ENDIF.

**    DATA :
**      lv_error_msg TYPE string,
**      lt_return    TYPE bapiret2_t.
**
**    CREATE OBJECT eo_order
**      EXPORTING
**        iv_vbeln             = iv_vbeln
**      EXCEPTIONS
**        initial_vbeln_exists = 1
**        OTHERS               = 2.
**
**    eo_order->ms_dialog_control-actvt = '03'.
**    eo_order->ms_dialog_control-event = /dbe/cl_order_engine=>c_ord_get.
**    eo_order->ms_dialog_control-display_if_locked = 'X'.
**    eo_order->ms_header_detail-vbeln = iv_vbeln.
**
**    TRY.
**        /dbe/cl_order_engine=>run( EXPORTING iv_event = /dbe/cl_order_engine=>c_ord_get
**                                             io_ord_object = eo_order ).
**
**      CATCH /dbe/cx_oe_nothing_selected /dbe/cx_oe_user_abort /dbe/cx_oe_event_denied /dbe/cx_oe_action_error /dbe/cx_oe_internal_error.
**        lt_return = eo_order->bal_export( ).
**        CONCATENATE 'Event ORD_GET failed in DBM order'(037) eo_order->ms_vbak_com-vbeln INTO lv_error_msg SEPARATED BY space.
**    ENDTRY.

  ENDMETHOD.


  METHOD post_i01_file.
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
    TYPES: BEGIN OF ty_post_i01,
             uuid TYPE string,
           END   OF ty_post_i01.
    DATA:
      file_content            TYPE xstring,
      file_length             TYPE i,

      lif_http_client         TYPE REF TO if_http_client,

      r_json                  TYPE string,
      ev_token_type           TYPE string,
      ev_access_token         TYPE string,

      lv_content_length_value TYPE i,
      lv_code                 TYPE i,
      lv_reason               TYPE string,
      lv_state_filters        TYPE string,
      lv_dummy                TYPE c,
      lo_authenticate         TYPE REF TO zcl_xp_authenticate,
      lo_database             TYPE REF TO zcl_xp_database,
      post_i01_response       TYPE ty_post_i01.
*& -------------------------------------------------------------------------- *
*   GET TOKEN
    CREATE OBJECT lo_authenticate.
    lo_database = zcl_xp_database=>get_instance( ).

    lo_authenticate->login(
      EXPORTING
        iv_company_code = company_code
        iv_server       = server
      IMPORTING
        ev_token_type   = ev_token_type
        ev_access_token = ev_access_token
    ).
*
    lif_http_client = zcl_xp_http_client=>get_instance(
      EXPORTING
        is_api          = VALUE #(
                                    server       = 'PREPROD'
                                    api_resource = 'JOB'
                                    crud_type    = 'POST'
                                    by_id        = ''
                                    action       = ''
                                    url          = |https://vega-aftersales-int.mercedes-benz.com/guk/cesv2/v2/claims/i01|
        )
        it_parameters   = VALUE #(
                                    ( name = 'countryCode' value = country_code )
                                    ( name = 'dealerCode'  value = dealer_code )
                                    ( name = 'language'    value = |{ language CASE = LOWER }| )
        )
        iv_token        = ev_access_token
      CHANGING
        io_database     = lo_database                " XJS: SAP Database Query
    ).

    lif_http_client->request->set_header_fields(
      fields = VALUE #(
                        ( name = 'accept'        value = '*/*' )
                        ( name = 'Content-Type'  value = 'multipart/form-data' )
     )
    ).

    DATA(lo_multipart) = lif_http_client->request->add_multipart( ).
    CALL METHOD lo_multipart->set_header_field
      EXPORTING
        name  = if_http_header_fields=>content_disposition
        value = |form-data; name="i01File"; filename="80701.I01"|.

    CALL METHOD lo_multipart->set_content_type
      EXPORTING
        content_type = 'application/I01'.

    read_file(
      IMPORTING
        file_content = file_content
        file_length  = file_length
    ).

    CALL METHOD lo_multipart->set_data
      EXPORTING
        data   = file_content
        length = file_length.
*& -------------------------------------------------------------------------- *
    DATA: lt_formfields TYPE tihttpnvp.
    lif_http_client->request->get_form_fields_cs(
      CHANGING
        fields = lt_formfields                 " Form fields
    ).

    DATA: lt_headerfields TYPE tihttpnvp.
    lif_http_client->request->get_header_fields(
      CHANGING
        fields = lt_headerfields               " Header fields
    ).
*& -------------------------------------------------------------------------- *
    lif_http_client->send(
      EXPORTING
        timeout                    = if_http_client=>co_timeout_infinite   " CO_TIMEOUT_DEFAULT Timeout of Answer Waiting Time
      EXCEPTIONS
        http_communication_failure = 1                                     " Communication Error
        http_invalid_state         = 2                                     " Invalid state
        http_processing_failed     = 3                                     " Error when processing method
        http_invalid_timeout       = 4                                     " Invalid Time Entry
        OTHERS                     = 5
    ).
*& -------------------------------------------------------------------------- *
    lif_http_client->receive(
      EXCEPTIONS
        http_communication_failure = 1                   " Communication Error
        http_invalid_state         = 2                   " Invalid state
        http_processing_failed     = 3                   " Error when processing method
        OTHERS                     = 4
    ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4.
    ENDIF.
*& -------------------------------------------------------------------------- *
    lif_http_client->response->get_status(
      IMPORTING
        code   = lv_code                                 " HTTP Status Code
        reason = lv_reason                               " HTTP status description
    ).
*& -------------------------------------------------------------------------- *
    IF sy-uname = 'AHMED.NASR'.
      BREAK-POINT.
    ENDIF.
*& -------------------------------------------------------------------------- *
    DATA(lv_cbin) = lif_http_client->response->get_cdata( ).
*& -------------------------------------------------------------------------- *
    DATA(lv_code_s) = CONV string( lv_code ).
    CASE lv_code_s+0(1).
      WHEN '2'.                                        " Successful

        /ui2/cl_json=>deserialize( EXPORTING json             = lif_http_client->response->get_cdata( )
                                             pretty_name      = /ui2/cl_json=>pretty_mode-camel_case
                                             assoc_arrays     = abap_true
                                             assoc_arrays_opt = abap_true
                                   CHANGING  data             = post_i01_response ).

        IF sy-uname = 'AHMED.NASR'.
          BREAK-POINT.
        ENDIF.

*        ZCL_XP_HTTP_CLIENT=>DISPLAY_RESPONSE( IV_DATA = CONV STRING( LIF_HTTP_CLIENT->RESPONSE->GET_CDATA( ) ) ).
**
**        get_i01_by_uuid(
**          EXPORTING
**            company_code     = company_code
**            server           = server
**            country_code     = country_code
**            dealer_code      = dealer_code
**            language         = language
**            uuid             = post_i01_response-uuid
**          IMPORTING
**            response_success = DATA(get_i01_byid_response_success)
**            response_error   = DATA(get_i01_byid_response_error)
**        ).
**        IF get_i01_byid_response_error IS NOT INITIAL.
**          IF sy-uname = 'AHMED.NASR'.
**            BREAK-POINT.
**          ENDIF.
**        ELSE.
**          IF sy-uname = 'AHMED.NASR'.
**            BREAK-POINT.
**          ENDIF.
**          DATA(lv_cbin_read) = lif_http_client->response->get_cdata( ).
**        ENDIF.

      WHEN '4'.                                        " Client Error. Please verify the request and try again with appropriate request parameters
        /ui2/cl_json=>deserialize( EXPORTING json        = lif_http_client->response->get_cdata( )
                                             pretty_name = /ui2/cl_json=>pretty_mode-camel_case
                                   CHANGING  data        = response_error ).

        zcl_xp_http_client=>display_response( iv_data = CONV string( lif_http_client->response->get_cdata( ) ) ).
      WHEN '5'.                                        " Internal server error or technical error
        /ui2/cl_json=>deserialize( EXPORTING json        = lif_http_client->response->get_cdata( )
                                             pretty_name = /ui2/cl_json=>pretty_mode-camel_case
                                   CHANGING  data        = response_error ).
      WHEN OTHERS.
    ENDCASE.
*& -------------------------------------------------------------------------- *
    DATA(lv_url)       = lif_http_client->create_abs_url( ).
    DATA(lv_uri_pcre) = COND #( WHEN line_exists( lt_headerfields[ name = '~request_uri' ] ) THEN lt_headerfields[ name = '~request_uri' ]-value ).

    REPLACE ALL OCCURRENCES OF PCRE lv_uri_pcre IN lv_url WITH ''.

    lo_database->log_api_call(
      iv_log = VALUE #(
                        company_code       = company_code
                        server             = server
                        application_type   = 'CLAIMS'
                        log_date           = sy-datum
                        log_time           = sy-uzeit
                        log_level          = COND #( WHEN lv_code_s+0(1) = '2' THEN 'INFO'
                                                     WHEN lv_code_s+0(1) = '4' OR lv_code_s+0(1) = '5' THEN 'ERROR'
                                                   )
                        http_method        = COND #( WHEN line_exists( lt_headerfields[ name = '~request_method' ] ) THEN lt_headerfields[ name = '~request_method' ]-value )
                        request_uri        = COND #( WHEN line_exists( lt_headerfields[ name = '~request_uri' ]    ) THEN lt_headerfields[ name = '~request_uri' ]-value )
                        service_name       = lv_url
                        request_headers    = /ui2/cl_json=>serialize( data = lt_headerfields pretty_name = /ui2/cl_json=>pretty_mode-camel_case )
                        request_parameters = /ui2/cl_json=>serialize( data = lt_formfields   pretty_name = /ui2/cl_json=>pretty_mode-camel_case )
                        request_body       = lif_http_client->request->get_cdata( )
                        response_body      = lif_http_client->response->get_cdata( )
                        status_code        = lv_code
                        log_timestamp      = xco_cp=>sy->moment( xco_cp_time=>time_zone->user )->as( xco_cp_time=>format->iso_8601_extended )->value
                        created_by         = sy-uname
                    )
    ).
*& -------------------------------------------------------------------------- *
    lif_http_client->close(
      EXCEPTIONS
        http_invalid_state = 1                           " Invalid state
        OTHERS             = 2
    ).
    IF sy-subrc <> 0.
      MESSAGE ID sy-msgid TYPE sy-msgty NUMBER sy-msgno
        WITH sy-msgv1 sy-msgv2 sy-msgv3 sy-msgv4 INTO lv_dummy.
    ENDIF.
*& -------------------------------------------------------------------------- *
  ENDMETHOD.


  METHOD read_file.
*&-------------------------------------------------------------*
*& Declarations
*&-------------------------------------------------------------*
    DATA:
      lt_string    TYPE TABLE OF string,
      lt_string1   TYPE TABLE OF char1024,
      lt_bin_data  TYPE TABLE OF tabl1024,
      lv_string    TYPE string,
      lt_filetable TYPE filetable,
      ls_filetable TYPE file_table,
      gv_rc        TYPE i,
      file_path    TYPE string.

*& ------------------------------------------------------- *
    DATA: t_string     TYPE TABLE OF string,
          file_string  TYPE string,
          file_xstring TYPE xstring.


    DATA: lv_input  TYPE string VALUE 'Short line',
          lv_output TYPE string,
          lv_padlen TYPE i,
          lv_spaces TYPE string.

******************************
    lt_string = gt_data.
******************************
    " Rebuild each line to 161 characters
    LOOP AT lt_string INTO lv_string WHERE table_line IS NOT INITIAL AND ( NOT table_line CO ' ' ).

      DATA(lv_strlen) = strlen( lv_string ).
      lv_padlen       = 160 - strlen( lv_string ).

      IF lv_padlen > 0.
        lv_spaces = repeat( val = ` ` occ = lv_padlen ).
        REPLACE FIRST OCCURRENCE OF REGEX '^(.*)$'
        IN lv_string
        WITH `$1` && lv_spaces.
      ENDIF.

      CONCATENATE file_string lv_string cl_abap_char_utilities=>newline INTO file_string.
    ENDLOOP.

    file_xstring     = xco_cp=>string( file_string )->as_xstring( xco_cp_character=>code_page->utf_8 )->value.
    DATA(lv_display) = cl_abap_conv_codepage=>create_in( )->convert( file_xstring ).

    file_content = file_xstring.
    file_length  = xstrlen( file_xstring ).

  ENDMETHOD.


  METHOD M_CLAIM_MAINTAIN.

    cl_ppeliwty_cntl=>claim_maintain(
      EXPORTING
        iv_header_guid         = iv_header_guid                 " Internal Identification for Warranty Header
        iv_version_guid        = iv_version_guid                 " Internal Identification for Warranty Version
        iv_item_guid           = iv_item_guid                 " GUID Warranty Item
        it_item_guid           = it_item_guid                 " Internal Identification for Warranty Item
        iv_fcode               = iv_fcode                 " Screens, Function Code That Triggered PAI
        it_pnwtyh_dia          = it_pnwtyh_dia                 " Dialog Table Header
        it_pnwtyv_dia          = it_pnwtyv_dia                 " Dialog Table Version
        it_pvwty_dia           = it_pvwty_dia                 " Dialog Table Item
        it_pvwty_version_dia   = it_pvwty_version_dia                 " Dialog Table Item
        iv_status_mode         = iv_status_mode                 " GUID Processing Mode
        it_texts               = it_texts                 " Table with Long Texts for Warranty Claim
        iv_spras               = iv_spras                 " SAP System, Current Language
        it_counter             = it_counter                 " TABLE TYPE FOR WTY_RIFLTCOUN
        it_wtyv_imrg_dia       = it_wtyv_imrg_dia                 " Table Type for PNWTYV_MRG_DYN
        it_prwty               = it_prwty                 " Table Type Warranty Claim (Relationship)
        it_wty_partner         = it_wty_partner                 " Table Type for WTY_PARTNER_TAB
      IMPORTING
        ev_change              = ev_change                 " Change After Action
        ev_change_claim_data   = ev_change_claim_data                 " Claim Fields Changed
        et_wtyv_imrg_dia_new   = et_wtyv_imrg_dia_new                 " Table Type for PNWTYV_MRG_DYN
      EXCEPTIONS
        authority_failed       = 1                " Authority Check Failed
        authority_force_failed = 2                " Authority Check Failed
        OTHERS                 = 3
    ).
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD m_read_claim.

    cl_ppeliwty_cntl=>claim_read(
      EXPORTING
        iv_buffer_read      = iv_buffer_read          " Only Read from Buffer
        iv_lock_flg         = iv_lock_flg             " LOCK NODE WHEN READING
        iv_with_partner     = iv_with_partner         " Read Partner for Claim 'X' Yes
        iv_with_long_texts  = iv_with_long_texts      " Read Texts for Claim
        iv_with_customizing = iv_with_customizing     " Customizing for Claim
        iv_with_node_text   = iv_with_node_text       " READ NODE TEXT
        iv_with_mess_log    = iv_with_mess_log        " Load Message Log
        iv_with_pricing     = iv_with_pricing         " Load Pricing Data
        iv_with_badi        = iv_with_badi            " Call BAdI Method READ_SUPPL_MASTER_DATA
        iv_clmno            = iv_clmno                " Claim Number Warranty
        iv_pnguid           = iv_pnguid               " Internal Number of iPPE Node
      IMPORTING
        et_pnwtyh           = et_pnwtyh                  " LIST OF PNWTYH RECORDS
        et_pnwtyv           = et_pnwtyv                  " LIST OF PNWTYV RECORDS
        et_pvwty            = et_pvwty                   " LIST OF PVWTY RECORDS
        et_prwty            = et_prwty                   " List of Prelids
        et_partner          = et_partner                 " Table Type WTY_PARTNER_BUFFER
        et_text_lines       = et_text_lines              " Table with Long Texts for Warranty Claim
        et_texts            = et_texts                   " Table with Long Texts for Warranty Claim
        et_cwty001t         = et_cwty001t                " Table Type for CWTY001
        et_cwty003t         = et_cwty003t                " Table Type for CWTY003T
        et_cwty001          = et_cwty001                 " Table Type for CWTY001
        et_cwtya05          = et_cwtya05                 " Table Type for CWTYA05
        et_cwtya05t         = et_cwtya05t                " Table Type for CWTYA05T
      EXCEPTIONS
        authority_failed    = 1                " No Authorization
        OTHERS              = 2
    ).
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD m_read_claim_buffer.

    cl_ppeliwty_cntl=>claim_read_buffer(
      EXPORTING
        iv_with_partner    = pwty_true             " Read Partner for Claim 'X' Yes
        iv_with_long_texts = pwty_true             " Read Texts for Claim
        iv_header_guid     = iv_header_guid         " Internal Identification for Warranty Header
        iv_clmno           = iv_clmno               " Claim number
      IMPORTING
        es_pnwtyh_dia      = es_pnwtyh_dia          " Dialog Table Header
        et_pnwtyv_dia      = et_pnwtyv_dia          " Dialog Table Version
        et_pvwty_dia       = et_pvwty_dia           " Dialog Table Item
        et_prwty           = et_prwty               " List of Prelids
        et_partner         = et_partner             " Table Type WTY_PARTNER_BUFFER
        et_texts           = et_texts               " Table with Long Texts for Warranty Claim
        et_counter         = et_counter             " TABLE TYPE FOR WTY_RIFLTCOUN
        et_wtyv_imrg_dia   = et_wtyv_imrg_dia       " Table Type for PNWTYV_MRG_DYN
        et_counter_vers    = et_counter_vers        " TABLE TYPE FOR WTY_RIFLTCOUN
        et_wty_partner     = et_wty_partner         " WTY_PARTNER_DYNPRO
      EXCEPTIONS
        header_not_found   = 1                " Claim Header Not in Temporary Data Buffer
        version_not_found  = 2                " No Version Found for Claim Header
        OTHERS             = 3
    ).
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.

  ENDMETHOD.


  METHOD m_save_claim.

*--- SAVE
    CALL METHOD cl_ppeliwty_cntl=>claim_save_buffer
      EXPORTING
        iv_header_guid   = iv_header_guid
        iv_gui_call      = pwty_true
      EXCEPTIONS
        authority_failed = 2
        OTHERS           = 1.
    IF sy-subrc <> 0.
      ev_error = abap_true.
    ENDIF.
*--- INITIALIZE
    CALL METHOD cl_ppeliwty_cntl=>claim_refresh_buffer.
    CALL FUNCTION 'PVSUIWTY_REFRESH_BUFFER'.

  ENDMETHOD.
ENDCLASS.
