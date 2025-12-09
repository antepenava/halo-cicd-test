-- liquibase formatted sql
-- changeset HALODB:1764329934301 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_pp_phpid.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_pp_phpid.sql:null:cd742f7dc4107c0838c4d0b252d164c5129487a4:create

create or replace force editionable view halodb.vw_mpd_mp_pp_phpid (
    mpd_mp_pp_id,
    mpd_st_source_id,
    public_phpid,
    sender_local_code,
    mpd_mp_pp_phpid_id,
    last_modified_date
) as
    select
        src.mpd_mp_pp_id,
        src.mpd_st_source_id,
        src.public_phpid,
        src.sender_local_code,
        src.mpd_mp_pp_phpid_id,
        src.last_modified_date
    from
        halodb.mpd_mp_pp_phpid src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

