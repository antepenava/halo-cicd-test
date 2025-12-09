create or replace force editionable view interface_datamart.vw_import_qmsdocs (
    training_id,
    name,
    version,
    process,
    valid_from,
    owner,
    source_rowid
) as
    select
        src.training_id,
        src.name,
        src.version,
        src.process,
        src.valid_from,
        src.owner,
        src.rowid as source_rowid
    from
        halodb.vw_import_qmsdocs src;


-- sqlcl_snapshot {"hash":"fe233da268cf9686764bfe9192be74480eab765a","type":"VIEW","name":"VW_IMPORT_QMSDOCS","schemaName":"INTERFACE_DATAMART","sxml":""}