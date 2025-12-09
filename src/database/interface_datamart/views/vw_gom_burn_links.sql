create or replace force editionable view interface_datamart.vw_gom_burn_links (
    id,
    user_login_id,
    created,
    used,
    hash,
    source_rowid
) as
    select
        src.id,
        src.user_login_id,
        src.created,
        src.used,
        src.hash,
        src.rowid as source_rowid
    from
        halodb.vw_gom_burn_links src;


-- sqlcl_snapshot {"hash":"3adc6416e917426d4313ec78b9d59d9a16ae3129","type":"VIEW","name":"VW_GOM_BURN_LINKS","schemaName":"INTERFACE_DATAMART","sxml":""}