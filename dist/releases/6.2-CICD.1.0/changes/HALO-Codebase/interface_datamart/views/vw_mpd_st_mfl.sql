-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991841 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_st_mfl.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_st_mfl.sql:null:dd58d178269a374a029051efbeac4559d1d4cf63:create

create or replace force editionable view interface_datamart.vw_mpd_st_mfl (
    mpd_st_mfl_id,
    owner_org_id,
    mpd_st_source_id,
    halo_code,
    comment_mfl,
    company_name,
    department,
    building,
    street,
    city,
    state,
    postcode,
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
        src.mpd_st_mfl_id,
        src.owner_org_id,
        src.mpd_st_source_id,
        src.halo_code,
        src.comment_mfl,
        src.company_name,
        src.department,
        src.building,
        src.street,
        src.city,
        src.state,
        src.postcode,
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
        halodb.vw_mpd_st_mfl src;

