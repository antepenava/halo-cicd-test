-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956317 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_activity_reg.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_activity_reg.sql:null:90b13bb80fd47f293707fcbacc69c3290c0781a3:create

create or replace force editionable view interface_datamart.vw_gom_activity_reg (
    gom_activity_reg_id,
    user_id,
    project_id,
    org_entity_id,
    master_id,
    activity_date,
    activity_description,
    createtime,
    activity_length,
    last_modified_date,
    source_rowid
) as
    select
        src.activity_id as gom_activity_reg_id,
        src.user_id,
        src.project_id,
        src.org_entity_id,
        src.master_id,
        src.activity_date,
        src.activity_description,
        src.createtime,
        src.activity_length,
        src.last_modified_date,
        src.rowid       as source_rowid
    from
        halodb.vw_gom_activity_reg src;

