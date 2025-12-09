create or replace force editionable view interface_datamart.vw_psr_batch (
    psr_batch_id,
    psr_approval_id,
    mir_reporter_details_id,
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
    source_rowid
) as
    select
        src.psr_batch_id,
        src.psr_approval_id,
        src.mir_reporter_details_id,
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
        src.rowid as source_rowid
    from
        halodb.vw_psr_batch src;


-- sqlcl_snapshot {"hash":"ca6bbcb9ca8c6fac27135f490d3d4b737828d099","type":"VIEW","name":"VW_PSR_BATCH","schemaName":"INTERFACE_DATAMART","sxml":""}