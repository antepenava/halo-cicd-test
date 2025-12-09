create or replace force editionable view halodb.vw_gom_halo_all_entity_ids (
    entity_id
) as
    select
        entity_id
    from
        halodb.gom_halo_entities src
    where
        nullified_date is null;


-- sqlcl_snapshot {"hash":"70f69ebee533a68cc69af01bf7233eb474573759","type":"VIEW","name":"VW_GOM_HALO_ALL_ENTITY_IDS","schemaName":"HALODB","sxml":""}