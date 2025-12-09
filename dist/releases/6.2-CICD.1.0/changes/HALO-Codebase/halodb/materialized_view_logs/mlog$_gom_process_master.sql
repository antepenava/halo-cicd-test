-- liquibase formatted sql
-- changeset HALODB:1764329288882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_view_logs\mlog$_gom_process_master.sql
-- sqlcl_snapshot src/database/halodb/materialized_view_logs/mlog$_gom_process_master.sql:null:c9cf0b6a4bee3c22463a57b1c3397ad18d0ef07d:create

create materialized view log on halodb.gom_process_master with
    rowid,
    sequence ( current_revision,
               entity_id,
               last_modified_date,
               master_approved_revision,
               master_coreprocess,
               master_created_by,
               master_createtime,
               master_deactivated,
               master_description,
               master_duedate,
               master_factorylocked,
               master_id,
               master_lastchanged,
               master_orgentity_dest_id,
               master_orgentity_id,
               master_parent_id,
               master_priority,
               master_priority_override,
               master_product_id,
               master_snippets,
               master_status,
               master_status_comments,
               master_study_id,
               master_title,
               master_type,
               master_url,
               master_user_id,
               master_wf_id,
               master_workflow_complete,
               nullification_reason,
               revision,
               source_system_ref )
    including new values;

