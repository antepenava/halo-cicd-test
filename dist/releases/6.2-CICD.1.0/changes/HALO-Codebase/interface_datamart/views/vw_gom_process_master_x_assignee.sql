-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329965959 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_process_master_x_assignee.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_process_master_x_assignee.sql:null:63d06aefd7c1120b17a8337a3ca64d79ff74b472:create

create or replace force editionable view interface_datamart.vw_gom_process_master_x_assignee (
    gom_process_master_x_assignee_id,
    assignment_type_id,
    gxa_master_id,
    gxa_master_user_id,
    created_date,
    gxa_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.gxa_id as gom_process_master_x_assignee_id,
        src.assignment_type_id,
        src.gxa_master_id,
        src.gxa_master_user_id,
        src.created_date,
        src.gxa_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_process_master_x_assignee src;

