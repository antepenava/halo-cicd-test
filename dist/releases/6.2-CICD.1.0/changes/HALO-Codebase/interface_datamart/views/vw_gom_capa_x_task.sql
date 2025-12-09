-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957604 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_capa_x_task.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_capa_x_task.sql:null:a224b6c56ae98adfcfa5c2a8f46973173cea0f4c:create

create or replace force editionable view interface_datamart.vw_gom_capa_x_task (
    gom_capa_x_task_id,
    cxt_capaid,
    cxt_taskid,
    capa_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.cxt_id as gom_capa_x_task_id,
        src.cxt_capaid,
        src.cxt_taskid,
        src.capa_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_capa_x_task src;

