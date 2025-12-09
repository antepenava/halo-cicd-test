-- liquibase formatted sql
-- changeset HALO:1764329082530 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_lk_validations.sql
-- sqlcl_snapshot src/database/halo/views/vw_lk_validations.sql:null:b3033489ac97a43954825f27e0e58318f715a924:create

create or replace force editionable view halo.vw_lk_validations (
    pk,
    validation_id,
    changed_timestamp,
    lv_refid,
    language_code,
    dup_weight,
    rule_type,
    rule_name,
    criteria_sql,
    rule_msg,
    exec_order,
    limit_to_task_step,
    tab_style,
    created_timestamp,
    limit_to_process,
    is_factory,
    requirement,
    entity_specific,
    enviroment_specific,
    block_distribution,
    last_modified_date,
    entity_id,
    rid
) as
    select
        lk.lv_id               as pk,
        lk.lv_numval1          as validation_id,
        lk.lv_lastchanged      as changed_timestamp,
        lk.lv_refid,
        lk.lv_language_code    as language_code,
        lk.lv_numval2          as dup_weight,  -- LV_NUMVAL2 = Duplicate search weight (0-1 - i.e. 0.7) / Score
        lk.lv_numval3          as rule_type,   -- LV_NUMVAL3 = Type
        lk.lv_charval1         as rule_name,   -- LV_CHARVAL1 = Rule / Tag name
        lk.lv_charval2         as criteria_sql,   -- LV_CHARVAL2 = Criteria (return one and only one value trigger)
        lk.lv_charval3         as rule_msg,   --  LV_CHARVAL3 = Validation message / Tag context
        lk.lv_charval4         as exec_order,   --  LV_CHARVAL4 = Execution order
        lk.lv_charval5         as limit_to_task_step,   --  LV_CHARVAL5 = Only run on specific workflow task step
        lk.lv_charval6         as tab_style,   --  LV_CHARVAL6 = Tab Style (Ref- Apex color and status modifiers)
        lk.lv_createtime       as created_timestamp,   -- LV_CREATETIME = Created
        lk.lv_limit_to_process as limit_to_process,
        lk.lv_is_factory       as is_factory,
        lk.lv_requirement      as requirement,
        lk.entity_specific     as entity_specific,
        lk.enviroment_specific as enviroment_specific,
        lk.block_distribution,
        lk.last_modified_date,
        lk.entity_id,
        lk.rowid               as rid
    from
        halo.gom_lv lk
    where
        lv_refid = 104;

