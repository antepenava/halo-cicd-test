-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954345 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_sender_diagnosis_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_sender_diagnosis_delete_log.sql:null:134ca81d27af68f89fddde178fa4709f3b196632:create

create or replace force editionable view interface_datamart.vw_adr_sender_diagnosis_delete_log (
    pk,
    adr_sender_diagnosis_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_h_3_r_id as adr_sender_diagnosis_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_h_3_r_delete_log src;

