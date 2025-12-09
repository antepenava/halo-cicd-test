-- liquibase formatted sql
-- changeset HALODB:1764329935677 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sci_ing_grp_ing.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sci_ing_grp_ing.sql:null:bb83c04e8a19c694f7baebafe2c1b4dd916140f2:create

create or replace force editionable view halodb.vw_mpd_sci_ing_grp_ing (
    mpd_sci_ing_grp_ing_id,
    mpd_substance_id,
    master_id,
    revision,
    mpd_sci_ing_grp_id,
    last_modified_date
) as
    select
        mpd_sci_ing_grp_ing_id,
        mpd_substance_id,
        master_id,
        revision,
        mpd_sci_ing_grp_id,
        last_modified_date
    from
        halodb.mpd_sci_ing_grp_ing
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

