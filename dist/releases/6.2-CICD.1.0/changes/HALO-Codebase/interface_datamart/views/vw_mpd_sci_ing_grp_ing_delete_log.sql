-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990865 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_sci_ing_grp_ing_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_sci_ing_grp_ing_delete_log.sql:null:9a29bc6cfc390f6c0f67c1524eb860e9f17b7510:create

create or replace force editionable view interface_datamart.vw_mpd_sci_ing_grp_ing_delete_log (
    pk,
    mpd_sci_ing_grp_ing_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sci_ing_grp_ing_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sci_ing_grp_ing_delete_log src;

