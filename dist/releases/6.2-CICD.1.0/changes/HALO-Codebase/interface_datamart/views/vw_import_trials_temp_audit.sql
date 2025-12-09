-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329973363 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_import_trials_temp_audit.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_import_trials_temp_audit.sql:null:a74f7e167ea2d76f62f651df4d8d6395f7c35d68:create

create or replace force editionable view interface_datamart.vw_import_trials_temp_audit (
    trial_number,
    product,
    global_allergen,
    objective,
    phase,
    trial_type,
    sponsor,
    countries,
    status,
    audit_seq,
    old_new,
    audit_user,
    audit_timestamp,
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
        src.audit_seq,
        src.old_new,
        src.audit_user,
        src.audit_timestamp,
        src.ictr,
        src.lplv,
        src.rowid as source_rowid
    from
        halodb.vw_import_trials_temp_audit src;

