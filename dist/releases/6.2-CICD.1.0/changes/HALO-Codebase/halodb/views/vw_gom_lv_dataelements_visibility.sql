-- liquibase formatted sql
-- changeset HALODB:1764329900386 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_lv_dataelements_visibility.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_lv_dataelements_visibility.sql:null:be46d1f3cd181e0e87e3ce97b2ef7c5c11507dc5:create

create or replace force editionable view halodb.vw_gom_lv_dataelements_visibility (
    lv_id,
    de_id,
    is_hidden,
    wf_id,
    is_hidden_in_ema_r3_xml,
    dataelement_name,
    default_value,
    use_query_condition,
    query_sql,
    country,
    use_additional_query_condition,
    query2,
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
        lk.lv_numval2          as is_hidden,   -- Hide this field? (defaults to No if not set)
        lk.lv_numval3          as wf_id,   -- Workflow (Leave blank to set for all workflows)
        lk.lv_numval4          as is_hidden_in_ema_r3_xml,   -- Hide In EMA R3 XML?
        lk.lv_charval1         as dataelement_name,   -- Dataelement Name
        lk.lv_charval2         as default_value,   -- Default value
        lk.lv_charval3         as use_query_condition,    -- Use Query Condition (Default value)
        lk.lv_charval4         as query_sql,   -- Query (Default value)
        lk.lv_charval5         as country,   -- Country (Local PII)
        lk.lv_charval6         as use_additional_query_condition,   -- Use additional Query Condition (Field display) 
        lk.lv_charval7         as query2,   -- Query (Field display - hide if no return value)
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
            lk.lv_refid = 1003
        and lk.entity_id = 1;

