-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329979694 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_meddra_low_level_term_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_meddra_low_level_term_delete_log.sql:null:960206d08cb76b864f2a144d2607e5a268657ad5:create

create or replace force editionable view interface_datamart.vw_meddra_low_level_term_delete_log (
    pk,
    meddra_low_level_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.meddra_low_level_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_meddra_low_level_term_delete_log src;

