create or replace force editionable view interface_datamart.vw_gom_temp_lob_storage (
    id,
    created,
    blobobj,
    filename,
    created_by,
    clobobj,
    source_rowid
) as
    select
        src.id,
        src.created,
        src.blobobj,
        src.filename,
        src.created_by,
        src.clobobj,
        src.rowid as source_rowid
    from
        halodb.vw_gom_temp_lob_storage src;


-- sqlcl_snapshot {"hash":"0e3d07f160bf805001b1fac87dd7f2bafd1487af","type":"VIEW","name":"VW_GOM_TEMP_LOB_STORAGE","schemaName":"INTERFACE_DATAMART","sxml":""}