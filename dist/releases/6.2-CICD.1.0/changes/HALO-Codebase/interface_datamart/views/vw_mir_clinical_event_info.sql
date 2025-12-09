-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982787 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_clinical_event_info.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_clinical_event_info.sql:null:cc7f946fc6220c4e114e6345bd7923b1ad0adb0c:create

create or replace force editionable view interface_datamart.vw_mir_clinical_event_info (
    mir_clinical_event_info_id,
    master_id,
    revision,
    event_description_narrative,
    imdrf_code_missing,
    num_patients_involved,
    current_dev_loc,
    current_dev_loc_other_text,
    dev_operator_at_event,
    dev_operator_at_event_other,
    dev_usage,
    dev_usage_other,
    created_date,
    corona_confirmed_flag,
    corona_confirmed_flag_decode,
    devices_involved,
    mfr_contacted_flag,
    mfr_contacted_flag_decode,
    covid_test_confirmed_flag,
    covid_test_confirmed_flag_decode,
    covid_test_details,
    injury_status,
    mp_supplier,
    summary_flag,
    summary_flag_decode,
    summary_count,
    event_procedure_type,
    patient_remedial_action,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_clinical_event_info_id,
        src.master_id,
        src.revision,
        src.event_description_narrative,
        src.imdrf_code_missing,
        src.num_patients_involved,
        src.current_dev_loc,
        src.current_dev_loc_other_text,
        src.dev_operator_at_event,
        src.dev_operator_at_event_other,
        src.dev_usage,
        src.dev_usage_other,
        src.created_date,
        src.corona_confirmed_flag,
        (
            select
                yesnodontknow_type_name
            from
                halodb.vw_lk_mir_yesnodontknow_type lk_flg
            where
                src.corona_confirmed_flag = lk_flg.yesnodontknow_type_id
        )         as corona_confirmed_flag_decode,
        src.devices_involved,
        src.mfr_contacted_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.mfr_contacted_flag = lk_flg.yesno_type_id
        )         as mfr_contacted_flag_decode,
        src.covid_test_confirmed_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.covid_test_confirmed_flag = lk_flg.yesno_type_id
        )         as covid_test_confirmed_flag_decode,
        src.covid_test_details,
        src.injury_status,
        src.mp_supplier,
        src.summary_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.summary_flag = lk_flg.yesno_type_id
        )         as summary_flag_decode,
        src.summary_count,
        src.event_procedure_type,
        src.patient_remedial_action,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_clinical_event_info src;

