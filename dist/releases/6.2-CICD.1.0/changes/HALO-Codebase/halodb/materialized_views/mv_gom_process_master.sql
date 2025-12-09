-- liquibase formatted sql
-- changeset HALODB:1764329290001 stripComments:false  logicalFilePath:HALO-Codebase\halodb\materialized_views\mv_gom_process_master.sql
-- sqlcl_snapshot src/database/halodb/materialized_views/mv_gom_process_master.sql:null:466283758b749e56c96eddcbf467e58906835a15:create

create materialized view halodb.mv_gom_process_master (
    master_id,
    master_lastchanged,
    master_createtime,
    master_orgentity_id,
    master_product_id,
    master_study_id,
    master_title,
    master_description,
    master_wf_id,
    master_duedate,
    master_type,
    master_coreprocess,
    master_parent_id,
    master_orgentity_dest_id,
    master_user_id,
    revision,
    current_revision,
    master_workflow_complete,
    master_url,
    master_snippets,
    master_approved_revision,
    master_deactivated,
    master_priority,
    master_priority_override,
    source_system_ref,
    master_created_by,
    master_status,
    master_status_comments,
    last_modified_date,
    master_factorylocked,
    entity_id,
    nullification_reason
) build immediate using index
    refresh force
    on demand
    with primary key
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        master_id,
        master_lastchanged,
        master_createtime,
        master_orgentity_id,
        master_product_id,
        master_study_id,
        master_title,
        master_description,
        master_wf_id,
        master_duedate,
        master_type,
        master_coreprocess,
        master_parent_id,
        master_orgentity_dest_id,
        master_user_id,
        revision,
        current_revision,
        master_workflow_complete,
        master_url,
        master_snippets,
        master_approved_revision,
        master_deactivated,
        master_priority,
        master_priority_override,
        source_system_ref,
        master_created_by,
        master_status,
        master_status_comments,
        last_modified_date,
        master_factorylocked,
        entity_id,
        nullification_reason
    from
        halodb.gom_process_master;

