*&---------------------------------------------------------------------*
*& Report ZXJS_UNLINKED_JOBS_REPORT
*&---------------------------------------------------------------------*
*&  Technical Consultant: Ahmed Hassanein
*&  Date:  02.03.2025
*&---------------------------------------------------------------------*
*&
*&
*&
*&---------------------------------------------------------------------*
REPORT ZXJS_UNLINKED_JOBS_REPORT.
*&---------------------------------------------------------------------*

INCLUDE: Z_XJS_UNLINKED_JOBS_REPORT_ALV,           " ALV Class Local Implementation
         Z_XJS_UNLINKED_JOBS_REPORT_TOP.           " Global Data
*&---------------------------------------------------------------------*

INITIALIZATION.

*&---------------------------------------------------------------------*
AT SELECTION-SCREEN OUTPUT.

*&---------------------------------------------------------------------*
START-OF-SELECTION.

*  LO_ATTACHMENT           = ZCL_XJS_ATTACHMENT=>GET_INSTANCE( ).
*  LO_EXTERNAL_REFERENCES  = ZCL_XJS_EXTERNAL_REFERENCES=>GET_INSTANCE( ).
*  LO_OPERATIONS           = ZCL_XJS_OPERATIONS=>GET_INSTANCE( ).
*  LO_PARTS                = ZCL_XJS_PARTS=>GET_INSTANCE( ).
*  LO_SERVICE_PACKAGES     = ZCL_XJS_SERVICE_PACKAGES=>GET_INSTANCE( ).
*  LO_SERVICE_MEASURES     = ZCL_XJS_SERVICE_MEASURES=>GET_INSTANCE( ).
*  LO_CUSTOMER_CONCERNS    = ZCL_XJS_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
*  LO_P_CUSTOMER_CONCERNS  = ZCL_XJS_P_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
*  LO_R_CUSTOMER_CONCERNS  = ZCL_XJS_R_CUSTOMER_CONCERNS=>GET_INSTANCE( ).
  LO_JOBS                 = ZCL_XJS_JOB=>GET_INSTANCE( ).

*&---------------------------------------------------------------------*
END-OF-SELECTION.

  CALL SCREEN '2000'.
*&--------------------------------------------------------------------- *
  INCLUDE Z_XJS_UNLINKED_JOBS_REPORT_PBO.
  INCLUDE Z_XJS_UNLINKED_JOBS_REPORT_PAI.
  INCLUDE Z_XJS_UNLINKED_JOBS_REPORT_F01.
*&--------------------------------------------------------------------- *
