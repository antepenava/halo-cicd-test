-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329952537 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_past_drug_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_past_drug_delete_log.sql:null:09382e8d738b0c82bd31023a09cf286a5bd24a91:create

create or replace force editionable view interface_datamart.vw_adr_patient_past_drug_delete_log (
    pk,
    adr_patient_past_drug_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_8_r_id as adr_patient_past_drug_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_8_r_delete_log src;

