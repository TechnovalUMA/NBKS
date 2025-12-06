*&---------------------------------------------------------------------*
*& Report ZXJS_TEST_ORDER_W_INTERFACE
*&---------------------------------------------------------------------*
*&  Technical Consultant: Ahmed Hassanein
*&  Date:  02.03.2025
*&---------------------------------------------------------------------*
*&
*&
*&
*&---------------------------------------------------------------------*
REPORT ZXJS_TEST_ORDER_W_INTERFACE.
*&---------------------------------------------------------------------*

INCLUDE: ZXJS_TEST_ORDER_INTERFACE_ALV,           " ALV Class Local Implementation
         ZXJS_TEST_ORDER_INTERFACE_TOP.           " Global Data
*&---------------------------------------------------------------------*

INITIALIZATION.

*&---------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.

*&---------------------------------------------------------------------*
START-OF-SELECTION.

  LO_ATTACHMENT           = ZCL_XJS_ATTACHMENT=>GET_INSTANCE( ).
  LO_EXTERNAL_REFERENCES  = ZCL_XJS_EXTERNAL_REFERENCES=>GET_INSTANCE( ).
  LO_OPERATIONS           = ZCL_XJS_OPERATIONS=>GET_INSTANCE( ).
  LO_PARTS                = ZCL_XJS_PARTS=>GET_INSTANCE( ).
  LO_SERVICE_PACKAGES     = ZCL_XJS_SERVICE_PACKAGES=>GET_INSTANCE( ).
  LO_SERVICE_MEASURES     = ZCL_XJS_SERVICE_MEASURES=>GET_INSTANCE( ).
  LO_CUSTOMER_CONCERNS    = ZCL_XJS_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
  LO_P_CUSTOMER_CONCERNS  = ZCL_XJS_P_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
  LO_R_CUSTOMER_CONCERNS  = ZCL_XJS_R_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
  LO_JOBS                 = ZCL_XJS_JOB=>GET_INSTANCE( ).

*&---------------------------------------------------------------------*
END-OF-SELECTION.

  CALL SCREEN '2000'.
*&--------------------------------------------------------------------- *
  INCLUDE ZXJS_TEST_ORDER_INTERFACE_PBO.
  INCLUDE ZXJS_TEST_ORDER_INTERFACE_PAI.
  INCLUDE ZXJS_TEST_ORDER_INTERFACE_F01.
*&--------------------------------------------------------------------- *
