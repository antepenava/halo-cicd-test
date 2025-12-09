-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951942 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_autopsy_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_autopsy_delete_log.sql:null:d2dfde684f9c73a596760f24f8f61107e0335e2f:create

create or replace force editionable view interface_datamart.vw_adr_patient_autopsy_delete_log (
    pk,
    adr_patient_autopsy_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_9_4_r_id as adr_patient_autopsy_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_9_4_r_delete_log src;

