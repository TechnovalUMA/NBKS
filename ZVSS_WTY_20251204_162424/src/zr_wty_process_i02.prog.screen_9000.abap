PROCESS BEFORE OUTPUT.

  MODULE status_9000.

  MODULE claims_active_tab_set.

  CALL SUBSCREEN:
       9001_sca INCLUDING g_claims-prog '9001',
       9002_sca INCLUDING g_claims-prog '9002',
       9003_sca INCLUDING g_claims-prog '9003',
       9004_sca INCLUDING g_claims-prog '9004',
       9005_sca INCLUDING g_claims-prog '9005',
       9006_sca INCLUDING g_claims-prog '9006',
       9007_sca INCLUDING g_claims-prog '9007',
       9008_sca INCLUDING g_claims-prog '9008'.

PROCESS AFTER INPUT.

  CALL SUBSCREEN:
       9001_sca,
       9002_sca,
       9003_sca,
       9004_sca,
       9005_sca,
       9006_sca,
       9007_sca,
       9008_sca.

  MODULE claims_active_tab_get.

  MODULE user_command_9000.
