-- liquibase formatted sql
-- changeset HALODB:1764329938730 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_psr_approval.sql
-- sqlcl_snapshot src/database/halodb/views/vw_psr_approval.sql:null:c90073d7a8962598fc7e841db482a2b8e1852f63:create

create or replace force editionable view halodb.vw_psr_approval (
    psr_approval_id,
    master_id,
    revision,
    psr_identifier,
    approval_status,
    approval_start_date,
    approval_end_date,
    gmdn_code,
    created_date,
    model_num,
    report_date,
    api_response,
    last_modified_date,
    mir_reporter_details_id
) as
    select
        psr_approval_id,
        master_id,
        revision,
        psr_identifier,
        approval_status,
        approval_start_date,
        approval_end_date,
        gmdn_code,
        created_date,
        model_num,
        report_date,
        api_response,
        last_modified_date,
        mir_reporter_details_id
    from
        halodb.psr_approval
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

