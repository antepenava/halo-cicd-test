-- liquibase formatted sql
-- changeset HALODB:1764329888174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_capa_x_task.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_capa_x_task.sql:null:fabf829cea5e588d7d99c042d58479a0117b8e9c:create

create or replace force editionable view halodb.vw_gom_capa_x_task (
    cxt_id,
    cxt_capaid,
    cxt_taskid,
    capa_revision,
    last_modified_date,
    entity_id
) as
    select
        src.cxt_id,
        src.cxt_capaid,
        src.cxt_taskid,
        src.capa_revision,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_capa_x_task src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

