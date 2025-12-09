-- liquibase formatted sql
-- changeset HALODB:1764329937968 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance_subid.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance_subid.sql:null:943caeb6a12a729ae7eaf4e0b00a11e915de118c:create

create or replace force editionable view halodb.vw_mpd_substance_subid (
    mpd_substance_subid_id,
    mpd_substance_id,
    mpd_st_source_id,
    public_subid,
    sender_local_code,
    last_modified_date
) as
    select
        src.mpd_substance_subid_id,
        src.mpd_substance_id,
        src.mpd_st_source_id,
        src.public_subid,
        src.sender_local_code,
        src.last_modified_date
    from
        halodb.mpd_substance_subid src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

