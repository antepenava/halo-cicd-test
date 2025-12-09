-- liquibase formatted sql
-- changeset HALODB:1764329933718 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_name.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_name.sql:null:77a0206ba091f63dd2e388e207c624d0eef831bc:create

create or replace force editionable view halodb.vw_mpd_mp_name (
    mpd_mp_name_id,
    mpd_mp_id,
    mpd_st_source_id,
    name_variation,
    language_code,
    sender_local_code,
    last_modified_date
) as
    select
        mpd_mp_name_id,
        mpd_mp_id,
        mpd_st_source_id,
        name_variation,
        language_code,
        sender_local_code,
        last_modified_date
    from
        halodb.mpd_mp_name
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

