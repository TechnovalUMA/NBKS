class ZCL_WTY_ORDER_UI_GBOX definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces /DBE/IF_EX_ORDER_UI_GBOX .
protected section.
private section.
ENDCLASS.



CLASS ZCL_WTY_ORDER_UI_GBOX IMPLEMENTATION.


  METHOD /dbe/if_ex_order_ui_gbox~before_screen_determination.
  ENDMETHOD.


  METHOD /dbe/if_ex_order_ui_gbox~get_screen_info.
  ENDMETHOD.


  METHOD /dbe/if_ex_order_ui_gbox~set_order_subscreen_data.

    IF iv_curr_repid = 'SAPLZWTY_DBE_ORDER_UI1'.

*   Provide the global order class to function group ZWTY_DBE_ORDER_UI1
      CALL FUNCTION 'ZWTY_FILL_ORDER_CLASS'
        EXPORTING
          io_order = io_order.

      CALL FUNCTION 'ZWTY_FILL_ORDER_UI_CLASS'
        EXPORTING
          io_order_ui = io_order_ui.

    ENDIF.

  ENDMETHOD.
ENDCLASS.
