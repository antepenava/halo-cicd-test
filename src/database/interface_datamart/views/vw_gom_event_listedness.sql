create or replace force editionable view interface_datamart.vw_gom_event_listedness (
    id,
    event_id,
    license_id,
    product_id,
    master_id,
    revision,
    assessment,
    datasheet_name,
    last_modified_date,
    source_rowid
) as
    select
        src.id,
        src.event_id,
        src.license_id,
        src.product_id,
        src.master_id,
        src.revision,
        src.assessment,
        src.datasheet_name,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_event_listedness src;


-- sqlcl_snapshot {"hash":"28fe4777b56b07092a25235a7a6f3717af9ac1f1","type":"VIEW","name":"VW_GOM_EVENT_LISTEDNESS","schemaName":"INTERFACE_DATAMART","sxml":""}