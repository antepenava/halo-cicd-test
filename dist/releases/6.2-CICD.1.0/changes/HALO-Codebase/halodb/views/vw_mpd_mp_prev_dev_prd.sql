-- liquibase formatted sql
-- changeset HALODB:1764329934573 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_prev_dev_prd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_prev_dev_prd.sql:null:eea6f4b92a9841ffc718d892d9bbda91d3834313:create

create or replace force editionable view halodb.vw_mpd_mp_prev_dev_prd (
    mpd_mp_id,
    mpd_st_source_id,
    sender_local_code,
    mpd_mp_prev_dev_prd_id,
    other_mpdid,
    other_mpdid_type,
    last_modified_date
) as
    select
        src.mpd_mp_id,
        src.mpd_st_source_id,
        src.sender_local_code,
        src.mpd_mp_prev_dev_prd_id,
        src.other_mpdid,
        src.other_mpdid_type,
        src.last_modified_date
    from
        halodb.mpd_mp_prev_dev_prd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

