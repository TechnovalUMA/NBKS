*"* local class implementation for public class
*"* use this source file for the implementation part of
*"* local helper classes
*  CLASS ltd_ocf_error_seam DEFINITION DEFERRED.

CLASS ltd_ocf_action_error_seam DEFINITION.
  PUBLIC SECTION.
    INTERFACES /DBE/if_oe_action_exe .
    INTERFACES if_badi_interface .
ENDCLASS.                    "ltd_ocf_error_seam DEFINITION
*----------------------------------------------------------------------*
*       CLASS ltd_ocf_error_seam IMPLEMENTATION
*----------------------------------------------------------------------*
*
*----------------------------------------------------------------------*
CLASS ltd_ocf_action_error_seam IMPLEMENTATION.
  METHOD /DBE/if_oe_action_exe~execution.
    RAISE EXCEPTION TYPE /DBE/cx_oe_action_error.
  ENDMETHOD.                    "/DBE/if_oe_action_exe~execution
ENDCLASS.                    "ltd_ocf_error_seam IMPLEMENTATION
