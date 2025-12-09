-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329985119 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_mfr_investigation_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_mfr_investigation_delete_log.sql:null:3e30d20123cc4646acfd7239d37f7a826ad375cc:create

create or replace force editionable view interface_datamart.vw_mir_mfr_investigation_delete_log (
    pk,
    mir_mfr_investigation_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_mfr_investigation_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_mfr_investigation_delete_log src;

