-- liquibase formatted sql
-- changeset HALODB:1764329884749 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_adr_safety_report_rfi_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_adr_safety_report_rfi_delete_log.sql:null:b3788c19fc5b051f905f1f9956be8d30aa241dc5:create

create or replace force editionable view halodb.vw_adr_safety_report_rfi_delete_log (
    pk,
    adr_safety_report_rfi_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_safety_report_rfi_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.adr_safety_report_rfi_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

