-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973281 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_import_trials.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_import_trials.sql:null:f29445ddbbfe5f5925178b4317d863b00229a292:create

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

