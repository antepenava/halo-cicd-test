-- liquibase formatted sql
-- changeset HALODB:1764329890628 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_data_load_templates_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_data_load_templates_delete_log.sql:null:d461c911f55fedda67fa70ee070458f4197f247e:create

create or replace force editionable view halodb.vw_gom_data_load_templates_delete_log (
    pk,
    gom_data_load_templates_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_data_load_templates_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_data_load_templates_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

