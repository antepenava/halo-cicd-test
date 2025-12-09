-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329974991 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_lk_mir_patient_info_code_choice.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_lk_mir_patient_info_code_choice.sql:null:c0f7c930f5a43f69b405ca656e5dd4359db185e1:create

create or replace force editionable view interface_datamart.vw_lk_mir_patient_info_code_choice (
    patient_info_code_choice_id,
    patient_info_code_choice_name,
    last_modified_date
) as
    select
        lv_numval1                         patient_info_code_choice_id,
        lv_charval1                        patient_info_code_choice_name,
        nvl(lv_lastchanged, lv_createtime) last_modified_date
    from
        halodb.vw_gom_lv lk
    where
        lv_refid = 174;

