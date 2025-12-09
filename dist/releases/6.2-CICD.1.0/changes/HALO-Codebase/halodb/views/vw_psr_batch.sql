-- liquibase formatted sql
-- changeset HALODB:1764329938883 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_psr_batch.sql
-- sqlcl_snapshot src/database/halodb/views/vw_psr_batch.sql:null:29a807b438333a4dfad33412c2acf209ea462cda:create

create or replace force editionable view halodb.vw_psr_batch (
    psr_batch_id,
    psr_approval_id,
    master_id,
    revision,
    psr_identifier,
    created_date,
    submission_date,
    ae_from_date,
    ae_to_date,
    contact_first_name,
    contact_last_name,
    contact_email,
    gmdn_code,
    model_num,
    manufacturer,
    api_response,
    last_modified_date,
    mir_reporter_details_id
) as
    select
        src.psr_batch_id,
        src.psr_approval_id,
        src.master_id,
        src.revision,
        src.psr_identifier,
        src.created_date,
        src.submission_date,
        src.ae_from_date,
        src.ae_to_date,
        src.contact_first_name,
        src.contact_last_name,
        src.contact_email,
        src.gmdn_code,
        src.model_num,
        src.manufacturer,
        src.api_response,
        src.last_modified_date,
        src.mir_reporter_details_id
    from
        halodb.psr_batch src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

