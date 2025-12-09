-- liquibase formatted sql
-- changeset HALO:1764329084812 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mpd_st_source.sql
-- sqlcl_snapshot src/database/halo/views/vw_mpd_st_source.sql:null:fed634c3b762f05eedb4b003a9aa5e0dc7e3d0c4:create

create or replace force editionable view halo.vw_mpd_st_source (
    source_name,
    halo_code,
    owner_org_id,
    comment_source,
    deprecated_flag,
    sender_local_code,
    mpd_st_source_id,
    country_iso2_code,
    created_date,
    created_by,
    replaced_date,
    replaced_by,
    nullified_date,
    nullified_by
) as
    select
        source_name,
        halo_code,
        owner_org_id,
        comment_source,
        deprecated_flag,
        sender_local_code,
        mpd_st_source_id,
        country_iso2_code,
        created_date,
        created_by,
        replaced_date,
        replaced_by,
        nullified_date,
        nullified_by
    from
        halo.mpd_st_source lk
    where
        lk.replaced_date is null
        and lk.nullified_date is null
    order by
        upper(source_name);

