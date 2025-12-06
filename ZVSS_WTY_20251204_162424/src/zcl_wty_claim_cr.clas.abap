class ZCL_WTY_CLAIM_CR definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces /DBE/IF_EX_S_WTY_CLAIM_CR .
protected section.
private section.
ENDCLASS.



CLASS ZCL_WTY_CLAIM_CR IMPLEMENTATION.


  method /DBE/IF_EX_S_WTY_CLAIM_CR~HEADER_CHANGE.
  endmethod.


  method /DBE/IF_EX_S_WTY_CLAIM_CR~HEADER_CHANGE_EXTENSION.
  endmethod.


  method /DBE/IF_EX_S_WTY_CLAIM_CR~ITEM_CHANGE.
  endmethod.


  METHOD /dbe/if_ex_s_wty_claim_cr~item_change_extension.

    DATA :
      ls_x031l     TYPE x031l,
      lt_x031l     TYPE TABLE OF x031l,
      lv_field(61) TYPE c,
      lv_ref_no    TYPE wty_refno.

    FIELD-SYMBOLS: <field_value> TYPE any.

    READ TABLE io_order->mt_vbap_com INTO DATA(ls_vbap) WITH KEY posnr = iv_posnr.
    IF sy-subrc EQ 0.

      READ TABLE io_order->mt_job_com ASSIGNING FIELD-SYMBOL(<lfs_job_com>)
                                      WITH KEY vbeln = io_order->ms_header_detail-vbeln
                                               jobnr = ls_vbap-jobs.
      IF sy-subrc EQ 0.
        LOOP AT ct_extensionin ASSIGNING FIELD-SYMBOL(<lfs_extensionin>) WHERE structure = 'WTY_PVWTY_CUST'.

          CASE <lfs_extensionin>-valuepart1.
            WHEN 'Z_JOBNR'.
              <lfs_extensionin>-valuepart2 = ls_vbap-jobs.
            WHEN 'Z_SPLIT'.
              <lfs_extensionin>-valuepart2 = VALUE #( io_order->mt_warranty_detail[ 1 ]-/dbe/splnr OPTIONAL ).
            WHEN 'Z_SEQ_NO'.
              <lfs_extensionin>-valuepart2 = ls_vbap-jobs+3.
            WHEN OTHERS.

              CONCATENATE '<lfs_job_com>-' <lfs_extensionin>-valuepart1 INTO lv_field.
              ASSIGN (lv_field) TO <field_value>.
              IF <field_value> IS ASSIGNED.
                <lfs_extensionin>-valuepart2 = <field_value>.
              ENDIF.

          ENDCASE.
        ENDLOOP.
      ENDIF.
    ENDIF.

  ENDMETHOD.


  method /DBE/IF_EX_S_WTY_CLAIM_CR~PRICING_CHANGE.
  endmethod.


  method /DBE/IF_EX_S_WTY_CLAIM_CR~VERSION_CHANGE.
  endmethod.


  method /DBE/IF_EX_S_WTY_CLAIM_CR~VERSION_CHANGE_EXTENSION.
  endmethod.
ENDCLASS.
