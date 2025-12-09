-- liquibase formatted sql
-- changeset HALODB:1764329917165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_import_trials_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/views/vw_import_trials_temp_audit.sql:null:00fefef3efcd2fc5f538719ba5ef2a76bd9ef70c:create

create or replace force editionable view halodb.vw_import_trials_temp_audit (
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
        audit_seq,
        old_new,
        audit_user,
        audit_timestamp,
        ictr,
        lplv
    from
        halodb.import_trials_temp_audit src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

