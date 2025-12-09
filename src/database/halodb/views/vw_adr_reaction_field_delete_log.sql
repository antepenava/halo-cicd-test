create or replace force editionable view halodb.vw_adr_reaction_field_delete_log (
    pk,
    adr_reaction_field_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.adr_reaction_field_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.adr_reaction_field_delete_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"7732e0a78d343848d4f3176bc22e6230669ba561","type":"VIEW","name":"VW_ADR_REACTION_FIELD_DELETE_LOG","schemaName":"HALODB","sxml":""}