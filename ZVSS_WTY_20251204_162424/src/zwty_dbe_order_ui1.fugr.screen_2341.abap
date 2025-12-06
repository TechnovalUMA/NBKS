
PROCESS BEFORE OUTPUT.
  MODULE readdata_2341.

* Set Name of Employee
  MODULE set_empl_name_2341.

* Set job type description
  MODULE set_job_type_descr_2341.

* Set DW description
  MODULE set_job_reject_descr_2341.

  MODULE setfields_2341.

* save old currency data for job N:1313093
  MODULE m_save_old_currency_job.

  MODULE m_restore_screen_cursor.                "N:2533234

PROCESS AFTER INPUT.

* check changes of price or price currency
  CHAIN.
    FIELD /DBE/job_com-price_job.
    FIELD /DBE/job_com-price_job_k2.
    FIELD /DBE/job_com-price_job_lbr.
    FIELD /DBE/job_com-price_job_lbr_k2.
    FIELD /DBE/job_com-price_job_part.
    FIELD /DBE/job_com-price_job_part_k2.

    MODULE m_check_prices_job.
  ENDCHAIN.                                                 "N:1313093

  FIELD /DBE/job_com-jobnr MODULE m_jobnr_changed ON REQUEST.
* call the text pop up window if the user click on long text icon
  MODULE m_job_long_text.
  MODULE switchdata_2341_pai.
  MODULE user_command_2341.

  MODULE m_check_screen_cursor.                  "N:2533234

PROCESS ON VALUE-REQUEST.
  FIELD /DBE/job_com-split_indicator MODULE m_spl_ind_f4.
  FIELD /DBE/job_com-kdauf_aufk      MODULE m_kdauf_aufk_f4.
  FIELD /DBE/job_com-kdpos_aufk      MODULE m_kdauf_aufk_f4.
*  FIELD /DBE/job_com-labval          MODULE m_labval_2341_f4.
