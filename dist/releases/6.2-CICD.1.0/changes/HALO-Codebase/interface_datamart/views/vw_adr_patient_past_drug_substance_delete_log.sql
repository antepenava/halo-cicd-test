-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329952696 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_patient_past_drug_substance_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_patient_past_drug_substance_delete_log.sql:null:df640abbe6abb270ecc6f4a904418f93797b8c9f:create

create or replace force editionable view interface_datamart.vw_adr_patient_past_drug_substance_delete_log (
    pk,
    adr_patient_past_drug_substance_id,
    master_id,
    revision,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_d_8_r_substance_id as adr_patient_past_drug_substance_id,
        src.master_id,
        src.revision,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_d_8_r_substance_delete_log src;

