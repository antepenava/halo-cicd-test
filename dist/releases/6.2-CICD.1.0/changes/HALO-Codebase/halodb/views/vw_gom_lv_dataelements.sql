-- liquibase formatted sql
-- changeset HALODB:1764329900261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_lv_dataelements.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_lv_dataelements.sql:null:77736df1f5caf83cf3e0ea2e7381b037df9c977e:create

create or replace force editionable view halodb.vw_gom_lv_dataelements (
    lv_id,
    de_id,
    is_master_id,
    low_threshold,
    high_threshold,
    apex_item_name,
    dataelement_description,
    unique_element_name,
    is_master_revision,
    table_name,
    column_name,
    case_comparison_join_statement,
    limit_to_process,
    lv_requirement,
    lv_is_factory,
    entity_specific,
    enviroment_specific,
    block_distribution,
    created_date,
    updated_date,
    nullified_date,
    last_modified_date,
    lv_refid,
    entity_id,
    rid
) as
    select
        lk.lv_id               as lv_id,
        lk.lv_numval1          as de_id,
        lk.lv_numval2          as is_master_id,
        lk.lv_numval3          as low_threshold,   -- Low threshold
        lk.lv_numval4          as high_threshold,   -- High threshold
        lk.lv_charval1         as apex_item_name,   -- Dataelement Name (APEX item name)
        lk.lv_charval2         as dataelement_description,   -- Dataelement Description
        lk.lv_charval3         as unique_element_name,    -- Unique element name
        lk.lv_charval4         as is_master_revision,   -- Element is Master Revision?
        lk.lv_charval5         as table_name,   -- Table name
        lk.lv_charval6         as column_name,   -- Column name
        lk.lv_charval7         as case_comparison_join_statement,   -- Case comparison join statement
        lk.lv_limit_to_process as limit_to_process,
        lk.lv_requirement      as lv_requirement,
        lk.lv_is_factory       as lv_is_factory,
        lk.entity_specific     as entity_specific,
        lk.enviroment_specific as enviroment_specific,
        lk.block_distribution  as block_distribution,
        lk.lv_createtime       as created_date,
        lk.lv_lastchanged      as updated_date,
        lk.nullified_date,
        lk.last_modified_date,
        lk.lv_refid            as lv_refid,
        lk.entity_id           as entity_id,
        lk.rowid               as rid
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 103
        and lk.entity_id = 1;

