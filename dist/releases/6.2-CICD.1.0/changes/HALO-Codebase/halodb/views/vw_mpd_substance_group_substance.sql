-- liquibase formatted sql
-- changeset HALODB:1764329937525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance_group_substance.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance_group_substance.sql:null:5d138b5f2d48dca4de1ac2d13b0836b8b963c2f7:create

create or replace force editionable view halodb.vw_mpd_substance_group_substance (
    mpd_substance_id,
    mpd_substance_group_id,
    mpd_substance_group_substance_id,
    last_modified_date
) as
    select
        src.mpd_substance_id,
        src.mpd_substance_group_id,
        src.mpd_substance_group_substance_id,
        src.last_modified_date
    from
        halodb.mpd_substance_group_substance src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

