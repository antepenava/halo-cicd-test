-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990112 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_inspecific_term_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_inspecific_term_delete_log.sql:null:69ab321a18b68fd06ba1ac2a2ccfb3117c4da440:create

create or replace force editionable view interface_datamart.vw_mpd_pi_inspecific_term_delete_log (
    pk,
    mpd_pi_inspecific_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_pi_inspecific_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_pi_inspecific_term_delete_log src;

