-- liquibase formatted sql
-- changeset HALODB:1764329905433 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_process_master_x_territory_delete_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_process_master_x_territory_delete_log.sql:null:4fb7634dcb063e5f5425c95eef9737647004eab4:create

create or replace force editionable view halodb.vw_gom_process_master_x_territory_delete_log (
    pk,
    gom_process_master_x_territory_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_process_master_x_territory_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.gom_process_master_x_territory_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

