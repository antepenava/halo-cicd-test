-- liquibase formatted sql
-- changeset HALO:1764246460935 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_backend_audit_log.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_backend_audit_log.sql:null:6bcb9c0c3723639b5959a4eb69f42e480e0d8733:create

create or replace procedure halo.gom_backend_audit_log is
    ------------------------------------------------
    -- Purpose:            Processes all HALO audit log entries for all records. Can be run by a backend job in the root database schema, to periodically clean the audit log staging tables.
    -- Input/Output:
    -- Version:            1.0, 01-Dec-2020
    -- Changes:            1.0, Created (PSP)
    --                     2.0, Removed call to GOM_USERGROUPS_AUD_PROC,   GOM_USERS_IN_GROUPS_AUD_PROC() (handled by trigger) JIRA-HLP-1904
    --                     3.0, SB 16-10-2023, Added creation of APEX session JIRA HLP-5259
    --                     3.1, JD 19-10-2023, Removed session creation (moved to HALO_BACKEND_JOBS_MT.GOM_BACKEND_AUDIT_LOG_MT)
    --                     4.0, JD 21-02-2024, added call for GOM_PROCESS_MASTER_X_PRODUCTS_AUD_PROC 
    ------------------------------------------------

begin
    if gom_get_common_profile_value(
        parameter => 'Audit log',
        key       => 'Backend execution',
        flip      => 0
    ) = 1 then
        gom_lv_aud_proc();
        gom_lv_metadata_aud_proc();
        gom_process_master_aud_proc();
        gom_process_child_aud_proc();
        gom_process_crossref_aud_proc();
        gom_orgentities_aud_proc();
        gom_wf_aud_proc();
        gom_wf_tasks_aud_proc();
        gom_process_master_x_products_aud_proc();
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_BACKEND_AUDIT_LOG', 1,
                                 'GOM_BACKEND_AUDIT_LOG: Backend processing of audit log entries completed');
    else
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_BACKEND_AUDIT_LOG', 1,
                                 'GOM_BACKEND_AUDIT_LOG: Backend processing of audit log entries completed without updates (the audit log switch "Audit log > Backend execcution" is not enabled)'
                                 );
    end if;

    commit;
end;
/

