-- liquibase formatted sql
-- changeset HALODB:1764329926499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mir_admin_info.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mir_admin_info.sql:null:4c48fcd9bff7d1c22055a8ff9cc6203c8ca8c6a6:create

create or replace force editionable view halodb.vw_mir_admin_info (
    mir_admin_info_id,
    mir_contact_info_rep_ar_id,
    mir_contact_info_rep_mfr_id,
    mir_contact_info_rep_other_id,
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
    master_id,
    revision,
    created_date,
    last_modified_date
) as
    select
        src.mir_admin_info_id,
        src.mir_contact_info_rep_ar_id,
        src.mir_contact_info_rep_mfr_id,
        src.mir_contact_info_rep_other_id,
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
        src.master_id,
        src.revision,
        src.created_date,
        src.last_modified_date
    from
        halodb.mir_admin_info src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

