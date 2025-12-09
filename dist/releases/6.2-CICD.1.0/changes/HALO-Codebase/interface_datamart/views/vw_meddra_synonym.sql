-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982060 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_synonym.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_synonym.sql:null:4aae638e51b2f38595ba009e42d9f4f32530f906:create

create or replace force editionable view interface_datamart.vw_meddra_synonym (
    meddra_synonym_id,
    owner_org_id,
    mpd_st_source_id,
    language_code,
    synonym_name,
    standard_name,
    sender_local_code,
    created_by,
    created_date,
    updated_by,
    updated_date,
    nullified_by,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.meddra_synonym_id,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.language_code,
        src.synonym_name,
        src.standard_name,
        src.sender_local_code,
        src.created_by,
        src.created_date,
        src.updated_by,
        src.updated_date,
        src.nullified_by,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_meddra_synonym src;

