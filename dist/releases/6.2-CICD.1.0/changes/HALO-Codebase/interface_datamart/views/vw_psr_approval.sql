-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993467 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_psr_approval.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_psr_approval.sql:null:470c1b4bd4ce011025e6cd20acc2fb361d0b1794:create

create or replace force editionable view interface_datamart.vw_psr_approval (
    psr_approval_id,
    mir_reporter_details_id,
    master_id,
    revision,
    psr_identifier,
    approval_status,
    approval_status_decode,
    approval_start_date,
    approval_end_date,
    gmdn_code,
    created_date,
    model_num,
    report_date,
    api_response,
    last_modified_date,
    source_rowid
) as
    select
        src.psr_approval_id,
        src.mir_reporter_details_id,
        src.master_id,
        src.revision,
        src.psr_identifier,
        src.approval_status,
        decode(src.approval_status, 2, 'Approved', 3, 'Rejected',
               4, 'Closed', null) as approval_status_decode,
        src.approval_start_date,
        src.approval_end_date,
        src.gmdn_code,
        src.created_date,
        src.model_num,
        src.report_date,
        src.api_response,
        src.last_modified_date,
        src.rowid                 as source_rowid
    from
        halodb.vw_psr_approval src;

