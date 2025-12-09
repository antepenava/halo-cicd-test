-- liquibase formatted sql
-- changeset HALODB:1764329937834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance_name_misspelling.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance_name_misspelling.sql:null:61c86ff52b67a0fe8a07b0a2412a1931e38189f8:create

create or replace force editionable view halodb.vw_mpd_substance_name_misspelling (
    mpd_substance_name_misspelling_id,
    misspelling_name,
    owner_org_id,
    created_date,
    created_by,
    nullified_date,
    nullified_by,
    sender_local_code,
    updated_date,
    updated_by,
    standard_name,
    mpd_st_source_id,
    last_modified_date
) as
    select
        src.mpd_substance_name_misspelling_id,
        src.misspelling_name,
        src.owner_org_id,
        src.created_date,
        src.created_by,
        src.nullified_date,
        src.nullified_by,
        src.sender_local_code,
        src.updated_date,
        src.updated_by,
        src.standard_name,
        src.mpd_st_source_id,
        src.last_modified_date
    from
        halodb.mpd_substance_name_misspelling src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

