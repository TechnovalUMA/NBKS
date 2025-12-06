*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZXJS_CSA........................................*
DATA:  BEGIN OF STATUS_ZXJS_CSA                      .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXJS_CSA                      .
CONTROLS: TCTRL_ZXJS_CSA
            TYPE TABLEVIEW USING SCREEN '0007'.
*...processing: ZXJS_JOBTYPE_MAP................................*
DATA:  BEGIN OF STATUS_ZXJS_JOBTYPE_MAP              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXJS_JOBTYPE_MAP              .
CONTROLS: TCTRL_ZXJS_JOBTYPE_MAP
            TYPE TABLEVIEW USING SCREEN '0006'.
*...processing: ZXJS_JOB_TYPE...................................*
DATA:  BEGIN OF STATUS_ZXJS_JOB_TYPE                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXJS_JOB_TYPE                 .
CONTROLS: TCTRL_ZXJS_JOB_TYPE
            TYPE TABLEVIEW USING SCREEN '0001'.
*...processing: ZXJS_RANGES.....................................*
DATA:  BEGIN OF STATUS_ZXJS_RANGES                   .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZXJS_RANGES                   .
CONTROLS: TCTRL_ZXJS_RANGES
            TYPE TABLEVIEW USING SCREEN '0005'.
*.........table declarations:.................................*
TABLES: *ZXJS_CSA                      .
TABLES: *ZXJS_JOBTYPE_MAP              .
TABLES: *ZXJS_JOB_TYPE                 .
TABLES: *ZXJS_RANGES                   .
TABLES: ZXJS_CSA                       .
TABLES: ZXJS_JOBTYPE_MAP               .
TABLES: ZXJS_JOB_TYPE                  .
TABLES: ZXJS_RANGES                    .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
