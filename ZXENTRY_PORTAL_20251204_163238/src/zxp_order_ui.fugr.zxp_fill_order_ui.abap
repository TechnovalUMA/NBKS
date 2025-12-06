FUNCTION ZXP_FILL_ORDER_UI.
*"--------------------------------------------------------------------
*"*"Local Interface:
*"  IMPORTING
*"     REFERENCE(IO_ORDER) TYPE REF TO /DBE/CL_ORDER
*"     REFERENCE(IO_ORDER_UI) TYPE REF TO /DBE/CL_ORDER_UI
*"--------------------------------------------------------------------
  GO_ORDER    = IO_ORDER.
  GO_ORDER_UI = IO_ORDER_UI.

  SELECT SINGLE
    FROM ZXP_INT_SCENARIO
  FIELDS *
    WHERE ORDER_TYPE = @GO_ORDER->MS_VBAK_COM-H_AUFART
    INTO @DATA(INTEGRATION_SCENARIO).

  CASE INTEGRATION_SCENARIO-APPLICATION_TYPE.
    WHEN 'XJS'.
      PROGRAM = 'SAPLZXJS_ORDER_UI'.
      CASE GO_ORDER->MS_DIALOG_CONTROL-ACTAB.
        WHEN '01'.
          DYNNR   = '9001'.
        WHEN '02'.
          DYNNR   = '9002'.
        WHEN '03'.
          DYNNR   = '9003'.
        WHEN OTHERS.
      ENDCASE.

      CALL FUNCTION 'ZXJS_FILL_ORDER_UI'
        EXPORTING
          IO_ORDER    = IO_ORDER
          IO_ORDER_UI = IO_ORDER_UI.
    WHEN 'XHPJS'.
      PROGRAM = 'SAPLZXHPJS_ORDER_UI'.
      CASE GO_ORDER->MS_DIALOG_CONTROL-ACTAB.
        WHEN '01'.
          DYNNR   = '9001'.
        WHEN '02'.
          DYNNR   = '9002'.
        WHEN '03'.
          DYNNR   = '9003'.
        WHEN OTHERS.
      ENDCASE.

      CALL FUNCTION 'ZXHPJS_FILL_ORDER_UI'
        EXPORTING
          IO_ORDER    = IO_ORDER
          IO_ORDER_UI = IO_ORDER_UI.
    WHEN OTHERS.
      PROGRAM = 'SAPLZXP_ORDER_UI'.
      CASE GO_ORDER->MS_DIALOG_CONTROL-ACTAB.
        WHEN '01'.
          DYNNR   = '0001'.
        WHEN '02'.
          DYNNR   = '0002'.
        WHEN '03'.
          DYNNR   = '0003'.
        WHEN OTHERS.
      ENDCASE.
  ENDCASE.

ENDFUNCTION.
