create or replace force editionable view interface_datamart.vw_openfda_json (
    id,
    fetched_at,
    result,
    source_rowid
) as
    select
        src.id,
        src.fetched_at,
        src.result,
        src.rowid as source_rowid
    from
        halodb.vw_openfda_json src;


-- sqlcl_snapshot {"hash":"524b729f7045f6196a9f213341c3118722c1f686","type":"VIEW","name":"VW_OPENFDA_JSON","schemaName":"INTERFACE_DATAMART","sxml":""}