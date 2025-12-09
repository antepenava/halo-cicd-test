-- liquibase formatted sql
-- changeset HALODB:1764329884903 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_adr_safety_report_rfi_field_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_adr_safety_report_rfi_field_delete_log.sql:null:f1e57b85fa864050699963d7c00532139b7ec2c9:create

create or replace force editionable view halodb.vw_adr_safety_report_rfi_field_delete_log (
    pk,
    adr_safety_report_rfi_field_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_safety_report_rfi_field_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.adr_safety_report_rfi_field_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

