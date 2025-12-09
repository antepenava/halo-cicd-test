-- liquibase formatted sql
-- changeset HALODB:1764329935615 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sci_ing_grp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sci_ing_grp_delete_log.sql:null:4bf0960dcd0c7843d9c4307b7f86db659ede8795:create

create or replace force editionable view halodb.vw_mpd_sci_ing_grp_delete_log (
    pk,
    mpd_sci_ing_grp_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sci_ing_grp_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_sci_ing_grp_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

