-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329968378 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_templates.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_templates.sql:null:33c35e8daffa161265e6bc1fde92268b1f7fa9eb:create

create or replace force editionable view interface_datamart.vw_gom_templates (
    id,
    process_id,
    workflow_id,
    type_id,
    filename,
    template_name,
    modified,
    modified_by,
    template,
    nullified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.process_id,
        src.workflow_id,
        src.type_id,
        src.filename,
        src.template_name,
        src.modified,
        src.modified_by,
        src.template,
        src.nullified_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_templates src;

