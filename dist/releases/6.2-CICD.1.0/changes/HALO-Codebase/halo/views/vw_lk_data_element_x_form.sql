-- liquibase formatted sql
-- changeset HALO:1764329079016 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_data_element_x_form.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_data_element_x_form.sql:null:1eb2fbd9dca82ed57f4eca9c3767743df43f6d26:create

create or replace force editionable view halo.vw_lk_data_element_x_form (
    pk,
    changed_timestamp,
    lv_refid,
    language_code,
    page_num,
    data_element_id,
    validation_id,
    limit_to_task_step,
    created_timestamp,
    limit_to_process,
    is_factory,
    entity_specific,
    enviroment_specific,
    block_distribution,
    last_modified_date,
    entity_id,
    rid
) as
    select
        lk.lv_id               as pk,
        lk.lv_lastchanged      as changed_timestamp,
        lk.lv_refid,
        lk.lv_language_code    as language_code,
        lk.lv_numval1          as page_num,
        lk.lv_numval2          as data_element_id,
        lk.lv_numval3          as validation_id,
        lk.lv_charval5         as limit_to_task_step,
        lk.lv_createtime       as created_timestamp,
        lk.lv_limit_to_process as limit_to_process,
        lk.lv_is_factory       as is_factory,
        lk.entity_specific     as entity_specific,
        lk.enviroment_specific as enviroment_specific,
        lk.block_distribution,
        lk.last_modified_date,
        lk.entity_id,
        lk.rowid               as rid
    from
        halo.gom_lv lk
    where
        lv_refid = 102;

