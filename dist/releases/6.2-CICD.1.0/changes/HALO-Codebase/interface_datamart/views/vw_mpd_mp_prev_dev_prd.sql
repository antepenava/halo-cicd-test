-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989645 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_prev_dev_prd.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_prev_dev_prd.sql:null:47fc8fef576343b8b13b2bc4ec07f17cfca497d0:create

create or replace force editionable view interface_datamart.vw_mpd_mp_prev_dev_prd (
    mpd_mp_prev_dev_prd_id,
    mpd_mp_id,
    mpd_st_source_id,
    sender_local_code,
    other_mpdid,
    other_mpdid_type,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_prev_dev_prd_id,
        src.mpd_mp_id,
        src.mpd_st_source_id,
        src.sender_local_code,
        src.other_mpdid,
        src.other_mpdid_type,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_prev_dev_prd src;

