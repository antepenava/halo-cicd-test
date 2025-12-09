create or replace force editionable view interface_datamart.vw_gom_user_other_organizations (
    id,
    orgentity_id,
    user_id,
    readonly_ind,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.orgentity_id,
        src.user_id,
        src.readonly_ind,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_user_other_organizations src;


-- sqlcl_snapshot {"hash":"7d06794fd75f14b726184bb36a3406b593185c45","type":"VIEW","name":"VW_GOM_USER_OTHER_ORGANIZATIONS","schemaName":"INTERFACE_DATAMART","sxml":""}