create or replace force editionable view interface_datamart.vw_import_trials (
    trial_number,
    product,
    global_allergen,
    objective,
    phase,
    trial_type,
    sponsor,
    countries,
    status,
    ictr,
    lplv,
    source_rowid
) as
    select
        src.trial_number,
        src.product,
        src.global_allergen,
        src.objective,
        src.phase,
        src.trial_type,
        src.sponsor,
        src.countries,
        src.status,
        src.ictr,
        src.lplv,
        src.rowid as source_rowid
    from
        halodb.vw_import_trials src;


-- sqlcl_snapshot {"hash":"f29445ddbbfe5f5925178b4317d863b00229a292","type":"VIEW","name":"VW_IMPORT_TRIALS","schemaName":"INTERFACE_DATAMART","sxml":""}