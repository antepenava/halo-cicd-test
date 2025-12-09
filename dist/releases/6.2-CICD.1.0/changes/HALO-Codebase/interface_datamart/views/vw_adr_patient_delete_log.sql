-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329952136 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_delete_log.sql:null:f7c354a9eab6a7384a5e37f9fad89d8209dec134:create

create or replace force editionable view interface_datamart.vw_adr_patient_delete_log (
    pk,
    adr_patient_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_id as adr_patient_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_delete_log src;

