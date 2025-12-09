-- liquibase formatted sql
-- changeset HALODB:1764329937061 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_st_source.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_st_source.sql:null:f2008985ef8e41d06a2f55a4583857449852ed95:create

create or replace force editionable view halodb.vw_mpd_st_source (
    mpd_st_source_id,
    source_name,
    halo_code,
    owner_org_id,
    comment_source,
    created_date,
    created_by,
    replaced_date,
    replaced_by,
    nullified_date,
    nullified_by,
    deprecated_flag,
    sender_local_code,
    country_iso2_code,
    api_modified_date,
    api_last_modified_date,
    last_modified_date
) as
    select
        src.mpd_st_source_id,
        src.source_name,
        src.halo_code,
        src.owner_org_id,
        src.comment_source,
        src.created_date,
        src.created_by,
        src.replaced_date,
        src.replaced_by,
        src.nullified_date,
        src.nullified_by,
        src.deprecated_flag,
        src.sender_local_code,
        src.country_iso2_code,
        src.api_modified_date,
        src.api_last_modified_date,
        src.last_modified_date
    from
        halodb.mpd_st_source src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

