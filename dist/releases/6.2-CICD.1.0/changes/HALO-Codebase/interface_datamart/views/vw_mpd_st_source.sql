-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992153 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_st_source.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_st_source.sql:null:78846074d64c156c9bb38cc7670f926ae7bc077b:create

create or replace force editionable view interface_datamart.vw_mpd_st_source (
    mpd_st_source_id,
    owner_org_id,
    source_name,
    halo_code,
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
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_st_source_id,
        src.owner_org_id,
        src.source_name,
        src.halo_code,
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
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_st_source src;

