-- liquibase formatted sql
-- changeset HALO:1764246440293 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\halo_backend_jobs_mt.sql
-- sqlcl_snapshot src/database/halo/package_specs/halo_backend_jobs_mt.sql:null:618eaad990826f9262f7f8dac52e187c1c291530:create

create or replace package halo.halo_backend_jobs_mt as
/******************************************************************************
   NAME:       HALO_BACKEND_JOBS_MT
   PURPOSE:    Package contains multi-tenant wrapper procedures for backend jobs.

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2023/10/19  JD       Created this package.
   2.0   2024/02/08  PSP      PSP, Added GET_AZURE_MAIL, HLP-8069
******************************************************************************/

    procedure get_azure_mail;

    procedure gom_backend_audit_log_mt;

    procedure auto_assign_cases_mt;

    procedure gom_calculate_priority_mt;

    procedure gom_halobot_job_mt;

    procedure gom_get_textract_files_mt;

    procedure gom_lit_search_get_results_mt;

    procedure gom_get_e2b_files_mt;

    procedure gom_schedule_start_wfs_mt;

    procedure gom_remove_exp_case_locks_mt;

    procedure gom_notify_due_soon_tasks_mt;

    procedure gom_escalate_overdue_tasks_mt;

    procedure gom_task_cust_notif_backend_mt;

    procedure gom_check_halo_bot_job_health_mt;

    procedure sdb_transfer_attachments_mt;

    procedure sdb_get_submission_status_mt;

    procedure sdb_get_actions_status_mt;

    procedure gom_refresh_meddra_clusters_mt; --HLP-11090
end halo_backend_jobs_mt;
/

