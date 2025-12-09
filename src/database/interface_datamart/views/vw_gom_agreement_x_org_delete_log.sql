create or replace force editionable view interface_datamart.vw_gom_agreement_x_org_delete_log (
    pk,
    gom_agreement_x_org_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_agreement_x_org_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_agreement_x_org_delete_log src;


-- sqlcl_snapshot {"hash":"faff09d18a85d5d897809ab9ea96085796d6979f","type":"VIEW","name":"VW_GOM_AGREEMENT_X_ORG_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}