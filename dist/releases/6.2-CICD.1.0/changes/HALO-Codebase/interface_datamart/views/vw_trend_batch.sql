-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329995224 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_trend_batch.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_trend_batch.sql:null:8c9a733a40ab97e03ab2da3f7a54574ce148b172:create

create or replace force editionable view interface_datamart.vw_trend_batch (
    trend_batch_id,
    master_id,
    revision,
    report_date,
    org_name,
    contact_first_name,
    contact_last_name,
    contact_email,
    report_type,
    report_type_decode,
    adverse_event_from_date,
    adverse_event_to_date,
    adverse_event_from_date_format,
    adverse_event_to_date_format,
    nca_report_num,
    mfr_ref_num,
    nomenclature_code,
    model_num,
    imdrf_code_choice1,
    imdrf_clinical_code_choice1,
    imdrf_health_code_choice1,
    trend_based_upon_code,
    trend_based_upon_other,
    trend_info,
    trend_est_trigger_level,
    trend_identified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.trend_batch_id,
        src.master_id,
        src.revision,
        src.report_date,
        src.org_name,
        src.contact_first_name,
        src.contact_last_name,
        src.contact_email,
        src.report_type,
        lk_rt.report_type_name as report_type_decode,
        src.adverse_event_from_date,
        src.adverse_event_to_date,
        src.adverse_event_from_date_format,
        src.adverse_event_to_date_format,
        src.nca_report_num,
        src.mfr_ref_num,
        src.nomenclature_code,
        src.model_num,
        src.imdrf_code_choice1,
        src.imdrf_clinical_code_choice1,
        src.imdrf_health_code_choice1,
        src.trend_based_upon_code,
        src.trend_based_upon_other,
        src.trend_info,
        src.trend_est_trigger_level,
        src.trend_identified_date,
        src.last_modified_date,
        src.rowid              as source_rowid
    from
        halodb.vw_trend_batch        src
        left join halodb.vw_lk_mir_report_type lk_rt on src.report_type = lk_rt.lk_mir_report_type_id;

