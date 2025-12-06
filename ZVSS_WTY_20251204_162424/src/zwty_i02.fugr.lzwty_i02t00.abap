*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZWTY_I02_RTYP_01................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_RTYP_01              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_RTYP_01              .
CONTROLS: TCTRL_ZWTY_I02_RTYP_01
            TYPE TABLEVIEW USING SCREEN '9001'.
*...processing: ZWTY_I02_RTYP_10................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_RTYP_10              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_RTYP_10              .
CONTROLS: TCTRL_ZWTY_I02_RTYP_10
            TYPE TABLEVIEW USING SCREEN '9002'.
*...processing: ZWTY_I02_RTYP_20................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_RTYP_20              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_RTYP_20              .
CONTROLS: TCTRL_ZWTY_I02_RTYP_20
            TYPE TABLEVIEW USING SCREEN '9003'.
*...processing: ZWTY_I02_RTYP_22................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_RTYP_22              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_RTYP_22              .
CONTROLS: TCTRL_ZWTY_I02_RTYP_22
            TYPE TABLEVIEW USING SCREEN '9004'.
*...processing: ZWTY_I02_RTYP_28................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_RTYP_28              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_RTYP_28              .
CONTROLS: TCTRL_ZWTY_I02_RTYP_28
            TYPE TABLEVIEW USING SCREEN '9005'.
*...processing: ZWTY_I02_RTYP_50................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_RTYP_50              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_RTYP_50              .
CONTROLS: TCTRL_ZWTY_I02_RTYP_50
            TYPE TABLEVIEW USING SCREEN '9006'.
*...processing: ZWTY_I02_RTYP_60................................*
DATA:  BEGIN OF STATUS_ZWTY_I02_RTYP_60              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZWTY_I02_RTYP_60              .
CONTROLS: TCTRL_ZWTY_I02_RTYP_60
            TYPE TABLEVIEW USING SCREEN '9007'.
*.........table declarations:.................................*
TABLES: *ZWTY_I02_RTYP_01              .
TABLES: *ZWTY_I02_RTYP_10              .
TABLES: *ZWTY_I02_RTYP_20              .
TABLES: *ZWTY_I02_RTYP_22              .
TABLES: *ZWTY_I02_RTYP_28              .
TABLES: *ZWTY_I02_RTYP_50              .
TABLES: *ZWTY_I02_RTYP_60              .
TABLES: ZWTY_I02_RTYP_01               .
TABLES: ZWTY_I02_RTYP_10               .
TABLES: ZWTY_I02_RTYP_20               .
TABLES: ZWTY_I02_RTYP_22               .
TABLES: ZWTY_I02_RTYP_28               .
TABLES: ZWTY_I02_RTYP_50               .
TABLES: ZWTY_I02_RTYP_60               .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
