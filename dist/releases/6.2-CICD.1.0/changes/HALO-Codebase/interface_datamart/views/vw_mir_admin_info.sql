-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329982598 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_admin_info.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_admin_info.sql:null:9535b533bf9d94ff4b57edc8681d1de7e745fa12:create

create or replace force editionable view interface_datamart.vw_mir_admin_info (
    mir_admin_info_id,
    mir_contact_info_rep_ar_id,
    mir_contact_info_rep_mfr_id,
    mir_contact_info_rep_other_id,
    master_id,
    revision,
    nca_name,
    nca_address,
    nca_eudamed_num,
    nca_ref_num,
    eudamed_ref_num,
    report_date,
    adverse_event_date_from,
    adverse_event_date_to,
    mfr_awareness_date,
    report_type,
    report_next_date,
    event_classification,
    mfr_ref_num,
    fsca_mfr_internal_num,
    fsca_incidence_ref_num,
    fsca_nca_coordinating,
    trend_other_nca_recipients,
    created_date,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_admin_info_id,
        src.mir_contact_info_rep_ar_id,
        src.mir_contact_info_rep_mfr_id,
        src.mir_contact_info_rep_other_id,
        src.master_id,
        src.revision,
        src.nca_name,
        src.nca_address,
        src.nca_eudamed_num,
        src.nca_ref_num,
        src.eudamed_ref_num,
        src.report_date,
        src.adverse_event_date_from,
        src.adverse_event_date_to,
        src.mfr_awareness_date,
        src.report_type,
        src.report_next_date,
        src.event_classification,
        src.mfr_ref_num,
        src.fsca_mfr_internal_num,
        src.fsca_incidence_ref_num,
        src.fsca_nca_coordinating,
        src.trend_other_nca_recipients,
        src.created_date,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_admin_info src;

