-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329965448 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_crossref_temp_audit.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_crossref_temp_audit.sql:null:10779fe685f25b42136d2a0aab88dbcc976cb39b:create

create or replace force editionable view interface_datamart.vw_gom_process_crossref_temp_audit (
    gom_process_crossref_temp_audit_id,
    page_id,
    crossref_id,
    master_id,
    master_revision,
    study_list,
    product_list,
    orgentity_list,
    territory_list,
    custom_1,
    custom_2,
    custom_3,
    custom_4,
    custom_5,
    audit_seq,
    old_new,
    audit_user,
    audit_timestamp,
    child_sequence_no,
    source_rowid
) as
    select
        src.gom_process_crossref_temp_audit_id,
        src.page_id,
        src.crossref_id,
        src.master_id,
        src.master_revision,
        src.study_list,
        src.product_list,
        src.orgentity_list,
        src.territory_list,
        src.custom_1,
        src.custom_2,
        src.custom_3,
        src.custom_4,
        src.custom_5,
        src.audit_seq,
        src.old_new,
        src.audit_user,
        src.audit_timestamp,
        src.child_sequence_no,
        src.rowid as source_rowid
    from
        halodb.vw_gom_process_crossref_temp_audit src;

