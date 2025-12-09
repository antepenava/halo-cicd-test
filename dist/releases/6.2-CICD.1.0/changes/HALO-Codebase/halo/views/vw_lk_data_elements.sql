-- liquibase formatted sql
-- changeset HALO:1764329079133 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_data_elements.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_data_elements.sql:null:7de2aa786c76231015220cb020d73c095c3923f8:create

create or replace force editionable view halo.vw_lk_data_elements (
    pk,
    data_element_id,
    language_code,
    is_master_id,
    low_threshold,
    high_threshold,
    apex_item_name,
    data_element_description,
    unique_element_name,
    is_master_revision,
    table_name,
    column_name,
    case_comparison_join_statement,
    created_timestamp,
    updated_timestamp,
    nullified_timestamp,
    lv_refid,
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
        lk.lv_numval1          as data_element_id,
        lk.lv_language_code    as language_code,
        lk.lv_numval2          as is_master_id,
        lk.lv_numval3          as low_threshold,
        lk.lv_numval4          as high_threshold,
        lk.lv_charval1         as apex_item_name,
        lk.lv_charval2         as data_element_description,
        lk.lv_charval3         as unique_element_name,
        lk.lv_charval4         as is_master_revision,
        lk.lv_charval5         as table_name,
        lk.lv_charval6         as column_name,
        lk.lv_charval7         as case_comparison_join_statement,
        lk.lv_createtime       as created_timestamp,
        lk.lv_lastchanged      as updated_timestamp,
        lk.nullified_date      as nullified_timestamp,
        lk.lv_refid            as lv_refid,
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
        lv_refid = 103;

