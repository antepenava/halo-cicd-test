create or replace force editionable view interface_datamart.vw_adr_reaction_field (
    adr_reaction_field_id,
    adr_reaction_id,
    field_name,
    field_value,
    last_modified_date,
    source_rowid
) as
    select
        src.adr_reaction_field_id,
        src.adr_reaction_id,
        src.field_name,
        src.field_value,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_adr_reaction_field src;


-- sqlcl_snapshot {"hash":"483d064fd0e7ae25b04d2b38d3607fc8c1147ce9","type":"VIEW","name":"VW_ADR_REACTION_FIELD","schemaName":"INTERFACE_DATAMART","sxml":""}