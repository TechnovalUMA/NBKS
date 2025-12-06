*----------------------------------------------------------------------*
***INCLUDE LZWTY_TBLF01.
*----------------------------------------------------------------------*

FORM f_fill_uuid.

  zwty_i02_format-uuid = cl_system_uuid=>create_uuid_c22_static( ).

ENDFORM.
