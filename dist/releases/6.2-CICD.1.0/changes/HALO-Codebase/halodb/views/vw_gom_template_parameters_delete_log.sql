-- liquibase formatted sql
-- changeset HALODB:1764329907584 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_template_parameters_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_template_parameters_delete_log.sql:null:896ce996df8270c016746b791ecbc8bf91b60075:create

create or replace force editionable view halodb.vw_gom_template_parameters_delete_log (
    pk,
    gom_template_parameters_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_template_parameters_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_template_parameters_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

