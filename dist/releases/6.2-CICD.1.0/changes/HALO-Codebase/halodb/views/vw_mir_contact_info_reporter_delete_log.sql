-- liquibase formatted sql
-- changeset HALODB:1764329927013 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_contact_info_reporter_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_contact_info_reporter_delete_log.sql:null:5f641c9b9e9110e508e4bbecaf5e8515101638ca:create

create or replace force editionable view halodb.vw_mir_contact_info_reporter_delete_log (
    pk,
    mir_contact_info_reporter_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_contact_info_reporter_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.mir_contact_info_reporter_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

