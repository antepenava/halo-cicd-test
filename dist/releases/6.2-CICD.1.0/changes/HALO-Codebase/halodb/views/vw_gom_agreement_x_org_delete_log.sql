-- liquibase formatted sql
-- changeset HALODB:1764329887190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_agreement_x_org_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_agreement_x_org_delete_log.sql:null:a0c081c791b68a0c2fd6f995e5fb72c8087ddeee:create

create or replace force editionable view halodb.vw_gom_agreement_x_org_delete_log (
    pk,
    gom_agreement_x_org_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_agreement_x_org_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_agreement_x_org_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

