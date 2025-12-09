-- liquibase formatted sql
-- changeset HALODB:1764329925879 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_synonym.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_synonym.sql:null:8364b90cbcd5896fb263ad88d860af9c493b184d:create

create or replace force editionable view halodb.vw_meddra_synonym (
    meddra_synonym_id,
    language_code,
    synonym_name,
    standard_name,
    owner_org_id,
    mpd_st_source_id,
    sender_local_code,
    created_by,
    created_date,
    updated_by,
    updated_date,
    nullified_by,
    nullified_date,
    last_modified_date
) as
    select
        src.meddra_synonym_id,
        src.language_code,
        src.synonym_name,
        src.standard_name,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.sender_local_code,
        src.created_by,
        src.created_date,
        src.updated_by,
        src.updated_date,
        src.nullified_by,
        src.nullified_date,
        src.last_modified_date
    from
        halodb.meddra_synonym src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

