-- liquibase formatted sql
-- changeset HALO:1764324691647 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\halo_backend_jobs_mt.sql
-- sqlcl_snapshot src/database/halo/package_bodies/halo_backend_jobs_mt.sql:null:4e4b0f08604b12f7a79936e3e8fdb14e3ede1fda:create

create or replace package body halo.halo_backend_jobs_mt as
/******************************************************************************
   NAME:       HALO_BACKEND_JOBS_MT
   PURPOSE:    Package contains multi-tenant wrapper procedures for backend jobs.

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.0   2023/10/19  JD       Created this package.
   1.1   2024/02/26  VK       HLP-8185 - Removed Parallel job
******************************************************************************/

    procedure get_azure_mail is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GET_AZURE_MAIL_' || z.entity_id;
            v_sql := 'DECLARE'
                     || ' l_session_id   NUMBER;'
                     || ' BEGIN '
                     || ' apex_session.create_session(p_app_id => 100, p_page_id => 1, p_username => ''ADMIN'');'
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.AZURE_MAIL.GET_AZURE_MAIL();'
                     || ' l_session_id := APEX_CUSTOM_AUTH.GET_SESSION_ID;'
                     || ' apex_session.delete_session (p_session_id => l_session_id);'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end get_azure_mail;

    procedure gom_backend_audit_log_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'HALO_BACKEND_AUDIT_LOG_PROC_' || z.entity_id;
            v_sql := 'DECLARE'
                     || ' l_session_id   NUMBER;'
                     || ' BEGIN '
                     || ' apex_session.create_session(p_app_id => 100, p_page_id => 1, p_username => ''ADMIN'');'
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_BACKEND_AUDIT_LOG;'
                     || ' l_session_id := APEX_CUSTOM_AUTH.GET_SESSION_ID;'
                     || ' apex_session.delete_session (p_session_id => l_session_id);'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_backend_audit_log_mt;

    procedure auto_assign_cases_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'AUTO_ASSIGN_CASES_JOB_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_CASE_ASSIGNMENT.AUTO_ASSIGN_CASES;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end auto_assign_cases_mt;

    procedure gom_calculate_priority_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_CALCULATE_PRIORITY_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_CALCULATE_PRIORITY;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_calculate_priority_mt;

    procedure gom_halobot_job_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'HALOBOT_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_HALOBOT_JOB;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_halobot_job_mt;

    procedure gom_get_textract_files_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_GET_TEXTRACT_FILES_JOB_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_GET_TEXTRACT_FILES;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_get_textract_files_mt;

    procedure gom_lit_search_get_results_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_LIT_SEARCH_GET_RESULTS_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_LITERATURE_SEARCH_GET_RESULTS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_lit_search_get_results_mt;

    procedure gom_get_e2b_files_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_IMPORT_E2B_JOB_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_GET_E2B_FILES;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_get_e2b_files_mt;

    procedure gom_schedule_start_wfs_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_SCHEDULE_START_WFS_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_SCHEDULE_START_WORKFLOWS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_schedule_start_wfs_mt;

    procedure gom_remove_exp_case_locks_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_REMOVE_EXP_CASE_LOCKS_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_REMOVE_EXPIRED_CASE_LOCKS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_remove_exp_case_locks_mt;

    procedure gom_notify_due_soon_tasks_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'HALODUESOONTASKS_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_NOTIFY_DUE_SOON_TASKS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_notify_due_soon_tasks_mt;

    procedure gom_escalate_overdue_tasks_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'HALOESCALATIONMAILS_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_ESCALATE_OVERDUE_TASKS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_escalate_overdue_tasks_mt;

    procedure gom_task_cust_notif_backend_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_TASK_CUST_NOTIF_BACKEND_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_TASK_CUSTOM_NOTIFICATIONS_BACKEND;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_task_cust_notif_backend_mt;

    procedure gom_check_halo_bot_job_health_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_CHECK_HALO_BOT_JOB_HEALTH_JOB_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_CHECK_HALO_BOT_JOB_HEALTH;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_check_halo_bot_job_health_mt;

    procedure sdb_transfer_attachments_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'SDB_TRANSFER_ATTACHMENTS_JOB_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.SDB_TRANSFER_ATTACHMENTS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end sdb_transfer_attachments_mt;

    procedure sdb_get_submission_status_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'SDB_GET_SUBMISSION_STATUS_JOB_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.SDB_GET_SUBMISSION_STATUS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end sdb_get_submission_status_mt;

    procedure sdb_get_actions_status_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'SDB_GET_ACTIONS_STATUS_JOB_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.SDB_GET_ACTIONS_STATUS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end sdb_get_actions_status_mt;
    
    ---------------HLP-11090----------------------
    procedure gom_refresh_meddra_clusters_mt is
        v_job_name varchar2(50);
        v_sql      varchar2(2000);
    begin
        for z in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
            v_job_name := 'GOM_REFRESH_MEDDRA_CLUSTERS_MT_' || z.entity_id;
            v_sql := ' BEGIN '
                     || ' halo.halo_ctx.set_halo_entity_id('
                     || z.entity_id
                     || ');'
                     || ' HALO.GOM_REFRESH_MEDDRA_CLUSTERS;'
                     || ' END;';

            dbms_scheduler.create_job(
                job_name   => v_job_name,
                job_type   => 'PLSQL_BLOCK',
                job_action => v_sql,
                start_date => sysdate,
                auto_drop  => true,
                enabled    => true,
                comments   => 'Job created by procedure on ' || to_char(current_timestamp, 'rrrrmmddhh24miss')
            );

        end loop;
    end gom_refresh_meddra_clusters_mt;

end halo_backend_jobs_mt;
/

