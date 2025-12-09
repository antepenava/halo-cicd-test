-- liquibase formatted sql
-- changeset HALODB:1764329918977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_lk_mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/halodb/views/vw_lk_mir_patient_info_code_choice.sql:null:ad414c35b9f864d96b488880bb5262649543781a:create

create or replace force editionable view halodb.vw_lk_mir_patient_info_code_choice (
    lk_mir_patient_info_code_choice_id,
    code_choice_name,
    last_modified
) as
    select
        lk.lv_numval1                            as lk_mir_patient_info_code_choice_id,
        lk.lv_charval1                           as code_choice_name,
        nvl(lk.lv_lastchanged, lk.lv_createtime) as last_modified
    from
        halodb.gom_lv lk
    where
            lk.lv_refid = 174
        and lk.entity_id = 1;

