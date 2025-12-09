-- liquibase formatted sql
-- changeset HALODB:1764329904367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_crossref_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_crossref_temp_audit.sql:null:119857c167cf019e4e36e368516dc4b8bb88a33c:create

create or replace force editionable view halodb.vw_gom_process_crossref_temp_audit (
    gom_process_crossref_temp_audit_id,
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
    page_id,
    audit_seq,
    old_new,
    audit_user,
    audit_timestamp,
    crossref_id,
    child_sequence_no,
    entity_id
) as
    select
        src.gom_process_crossref_temp_audit_id,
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
        src.page_id,
        src.audit_seq,
        src.old_new,
        src.audit_user,
        src.audit_timestamp,
        src.crossref_id,
        src.child_sequence_no,
        src.entity_id
    from
        halodb.gom_process_crossref_temp_audit src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

