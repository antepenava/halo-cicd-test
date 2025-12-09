-- liquibase formatted sql
-- changeset HALODB:1764329936771 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_st_mfl.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_st_mfl.sql:null:83a3790f9e275ffdaadff8b49562c484f9225acd:create

create or replace force editionable view halodb.vw_mpd_st_mfl (
    mpd_st_mfl_id,
    halo_code,
    owner_org_id,
    mpd_st_source_id,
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
    last_modified_date
) as
    select
        mpd_st_mfl_id,
        halo_code,
        owner_org_id,
        mpd_st_source_id,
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
        last_modified_date
    from
        halodb.mpd_st_mfl
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

