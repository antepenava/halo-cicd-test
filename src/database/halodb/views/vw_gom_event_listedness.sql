create or replace force editionable view halodb.vw_gom_event_listedness (
    id,
    master_id,
    revision,
    product_id,
    event_id,
    license_id,
    datasheet_name,
    assessment,
    last_modified_date,
    entity_id
) as
    select
        id,
        master_id,
        revision,
        product_id,
        event_id,
        license_id,
        datasheet_name,
        assessment,
        last_modified_date,
        src.entity_id
    from
        halodb.gom_event_listedness src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"0a2bb2b2592660181847be355371596bbe1db826","type":"VIEW","name":"VW_GOM_EVENT_LISTEDNESS","schemaName":"HALODB","sxml":""}