-- liquibase formatted sql
-- changeset HALODB:1764329917093 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_import_trials.sql
-- sqlcl_snapshot src/database/halodb/views/vw_import_trials.sql:null:ee061dc62166137cd1d049696385b181d660282b:create

create or replace force editionable view halodb.vw_import_trials (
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
    lplv
) as
    select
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
        lplv
    from
        halodb.import_trials src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

