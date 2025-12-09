-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329948720 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_document_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_document_delete_log.sql:null:55726de67a9c9fb40bc743762fc2164d0db8bede:create

create or replace force editionable view interface_datamart.vw_adr_document_delete_log (
    pk,
    adr_document_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_c_1_6_1_r_id as adr_document_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_c_1_6_1_r_delete_log src;

