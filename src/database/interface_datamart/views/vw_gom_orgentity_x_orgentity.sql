create or replace force editionable view interface_datamart.vw_gom_orgentity_x_orgentity (
    gom_orgentity_x_orgentity_id,
    oxo_orgentity_id,
    oxo_orgentity_linked_id,
    oxo_orgentity_revision,
    last_modified_date,
    source_rowid
) as
    select
        src.oxo_id as gom_orgentity_x_orgentity_id,
        src.oxo_orgentity_id,
        src.oxo_orgentity_linked_id,
        src.oxo_orgentity_revision,
        src.last_modified_date,
        src.rowid  as source_rowid
    from
        halodb.vw_gom_orgentity_x_orgentity src;


-- sqlcl_snapshot {"hash":"f50566887dfd213273534502a81aecf09b08b027","type":"VIEW","name":"VW_GOM_ORGENTITY_X_ORGENTITY","schemaName":"INTERFACE_DATAMART","sxml":""}