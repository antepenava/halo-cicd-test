-- liquibase formatted sql
-- changeset HALODB:1764329886828 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_activity_reg.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_activity_reg.sql:null:82ecb1645d5a742e1102e1b6218f7eec886102f7:create

create or replace force editionable view halodb.vw_gom_activity_reg (
    activity_id,
    activity_date,
    activity_description,
    createtime,
    master_id,
    user_id,
    activity_length,
    project_id,
    org_entity_id,
    last_modified_date,
    entity_id
) as
    select
        src.activity_id,
        src.activity_date,
        src.activity_description,
        src.createtime,
        src.master_id,
        src.user_id,
        src.activity_length,
        src.project_id,
        src.org_entity_id,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_activity_reg src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

