-- liquibase formatted sql
-- changeset HALODB:1764329925102 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_smq_list.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_smq_list.sql:null:2ffaeeab2abcafb0fc0113b8d08fe2c968e6223c:create

create or replace force editionable view halodb.vw_meddra_smq_list (
    meddra_smq_list_id,
    meddra_version,
    language_code,
    smq_code,
    smq_name,
    smq_level,
    smq_description,
    smq_source,
    smq_note,
    status,
    smq_algorithm,
    comment_smq_list,
    tc_broad_master_id,
    tc_broad_revision,
    tc_narrow_master_id,
    tc_narrow_revision,
    last_modified_date
) as
    select
        src.meddra_smq_list_id,
        src.meddra_version,
        src.language_code,
        src.smq_code,
        src.smq_name,
        src.smq_level,
        src.smq_description,
        src.smq_source,
        src.smq_note,
        src.status,
        src.smq_algorithm,
        src.comment_smq_list,
        src.tc_broad_master_id,
        src.tc_broad_revision,
        src.tc_narrow_master_id,
        src.tc_narrow_revision,
        src.last_modified_date
    from
        halodb.meddra_smq_list src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

