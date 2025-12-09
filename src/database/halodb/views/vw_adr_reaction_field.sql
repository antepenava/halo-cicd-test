create or replace force editionable view halodb.vw_adr_reaction_field (
    adr_reaction_id,
    adr_reaction_field_id,
    field_name,
    field_value,
    last_modified_date
) as
    select
        src.adr_reaction_id,
        src.adr_reaction_field_id,
        src.field_name,
        src.field_value,
        src.last_modified_date
    from
        halodb.adr_reaction_field src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d266694b56ede3ea6489bab69e4ae3ababc906ea","type":"VIEW","name":"VW_ADR_REACTION_FIELD","schemaName":"HALODB","sxml":""}