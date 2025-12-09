-- liquibase formatted sql
-- changeset HALODB:1764329942047 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_trend_batch.sql
-- sqlcl_snapshot src/database/halodb/views/vw_trend_batch.sql:null:204ed74272957927691c3bc75fcff8eb48ca614c:create

create or replace force editionable view halodb.vw_trend_batch (
    trend_batch_id,
    master_id,
    revision,
    report_date,
    org_name,
    contact_first_name,
    contact_last_name,
    contact_email,
    report_type,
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
    last_modified_date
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
        src.last_modified_date
    from
        halodb.trend_batch src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

