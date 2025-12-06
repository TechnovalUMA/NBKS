class ZCL_WTY_JOB_OE_ACTION_PRE definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces /DBE/IF_OE_ACTION_PRE .
protected section.
private section.
ENDCLASS.



CLASS ZCL_WTY_JOB_OE_ACTION_PRE IMPLEMENTATION.


  METHOD /dbe/if_oe_action_pre~prepare.

    DATA :
      lo_order           TYPE REF TO /dbe/cl_order,
      lv_mandatory_error TYPE xfeld.

    IF is_action-oe_action = 'JOB_CHANGE'.
      TRY.
          lo_order ?= io_ord_object.
          DATA(lt_job_detail) = lo_order->mt_job_detail.
          LOOP AT lt_job_detail ASSIGNING FIELD-SYMBOL(<lfs_job_detail>) WHERE z_wty_type = '1'.

* Replaced Part
            IF <lfs_job_detail>-z_rplcd_part IS INITIAL.
              lv_mandatory_error = abap_true.
              MESSAGE e001(zwty_msg) WITH 'Replaced Part' 'Job' INTO DATA(lv_dummy).
              lo_order->bal_add_symessage( ).
            ENDIF.

* Replaced Date
            IF <lfs_job_detail>-z_rplcd_dt = '0000000' OR <lfs_job_detail>-z_rplcd_dt IS INITIAL.
              lv_mandatory_error = abap_true.
              MESSAGE e001(zwty_msg) WITH 'Date of Installation' 'Job' INTO lv_dummy.
              lo_order->bal_add_symessage( ).
            ENDIF.

* Replaced By
            IF <lfs_job_detail>-z_rplcd_by IS INITIAL.
              lv_mandatory_error = abap_true.
              MESSAGE e001(zwty_msg) WITH 'Replaced By' 'Job' INTO lv_dummy.
              lo_order->bal_add_symessage( ).
            ENDIF.

* Mileage
            IF <lfs_job_detail>-z_rplcd_mil = '0.000'.
              lv_mandatory_error = abap_true.
              MESSAGE e001(zwty_msg) WITH 'Mileage' 'Job' INTO lv_dummy.
              lo_order->bal_add_symessage( ).
            ENDIF.

* UoM
            IF <lfs_job_detail>-z_rplcd_uom IS INITIAL.
              lv_mandatory_error = abap_true.
              MESSAGE e001(zwty_msg) WITH 'Mileage UoM' 'Job' INTO lv_dummy.
              lo_order->bal_add_symessage( ).
            ENDIF.

          ENDLOOP.
          IF lv_mandatory_error = abap_true.
            RAISE EXCEPTION TYPE /dbe/cx_oe_action_denied.
          ENDIF.
        CATCH cx_sy_move_cast_error.
      ENDTRY.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
