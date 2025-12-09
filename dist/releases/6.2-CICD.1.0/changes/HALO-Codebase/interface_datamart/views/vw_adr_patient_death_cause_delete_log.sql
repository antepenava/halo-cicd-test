-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329952080 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_death_cause_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_death_cause_delete_log.sql:null:412012d681a4685fef91a1f25cbf782159ce5d13:create

create or replace force editionable view interface_datamart.vw_adr_patient_death_cause_delete_log (
    pk,
    adr_patient_death_cause_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_9_2_r_id as adr_patient_death_cause_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_9_2_r_delete_log src;

