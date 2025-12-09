-- liquibase formatted sql
-- changeset HALODB:1764329935732 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sci_ing_grp_ing_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sci_ing_grp_ing_delete_log.sql:null:addf0e1f6a13978c88ef1bf48ff7f1f1fea7f61c:create

create or replace force editionable view halodb.vw_mpd_sci_ing_grp_ing_delete_log (
    pk,
    mpd_sci_ing_grp_ing_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sci_ing_grp_ing_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mpd_sci_ing_grp_ing_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

