-- liquibase formatted sql
-- changeset HALODB:1764329929609 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_mfr_investigation_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_mfr_investigation_delete_log.sql:null:ae644d2c7945685874f6fb24591962cb84d74bdb:create

create or replace force editionable view halodb.vw_mir_mfr_investigation_delete_log (
    pk,
    mir_mfr_investigation_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_mfr_investigation_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_mfr_investigation_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

