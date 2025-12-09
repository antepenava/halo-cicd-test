-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329981408 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_smq_list.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_smq_list.sql:null:00dbbdb32d041eb02afa18806fa09680c55b7449:create

create or replace force editionable view interface_datamart.vw_meddra_smq_list (
    meddra_smq_list_id,
    tc_broad_master_id,
    tc_narrow_master_id,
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
    tc_broad_revision,
    tc_narrow_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_smq_list_id,
        src.tc_broad_master_id,
        src.tc_narrow_master_id,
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
        src.tc_broad_revision,
        src.tc_narrow_revision,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_smq_list src;

