create or replace force editionable view interface_datamart.vw_adr_parent_past_drug_substance_delete_log (
    pk,
    adr_parent_past_drug_substance_id,
    master_id,
    revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_10_8_r_substance_id as adr_parent_past_drug_substance_id,
        src.master_id,
        src.revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_10_8_r_substance_delete_log src;


-- sqlcl_snapshot {"hash":"74c1c64044e261a81c3384e741bc8366e87a9069","type":"VIEW","name":"VW_ADR_PARENT_PAST_DRUG_SUBSTANCE_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}