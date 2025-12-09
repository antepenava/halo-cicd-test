-- liquibase formatted sql
-- changeset HALODB:1764329888508 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_collection_x_prd_cd.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_collection_x_prd_cd.sql:null:43b84fa77c453d9c37c40e4fa3db261cad17ff80:create

create or replace force editionable view halodb.vw_gom_collection_x_prd_cd (
    gom_collection_x_prd_cd_id,
    gom_collection_x_prd_id,
    master_id,
    revision,
    whodd_c_old_version_id,
    whodd_c_new_version_id,
    scenario,
    cd_type,
    selection_type,
    selected_code,
    selected_code_type,
    selected_code_decode,
    affected_code,
    affected_code_type,
    affected_code_decode,
    parent_code,
    parent_code_type,
    parent_code_decode,
    field_name,
    old_value,
    old_value_decode,
    new_value,
    new_value_decode,
    change_comment,
    last_modified_date,
    entity_id
) as
    select
        src.gom_collection_x_prd_cd_id,
        src.gom_collection_x_prd_id,
        src.master_id,
        src.revision,
        src.whodd_c_old_version_id,
        src.whodd_c_new_version_id,
        src.scenario,
        src.cd_type,
        src.selection_type,
        src.selected_code,
        src.selected_code_type,
        src.selected_code_decode,
        src.affected_code,
        src.affected_code_type,
        src.affected_code_decode,
        src.parent_code,
        src.parent_code_type,
        src.parent_code_decode,
        src.field_name,
        src.old_value,
        src.old_value_decode,
        src.new_value,
        src.new_value_decode,
        src.change_comment,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_collection_x_prd_cd src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

