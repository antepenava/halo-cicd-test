-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329949575 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_drug_device_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_drug_device_delete_log.sql:null:3ce7e70588e7a1e6de7c95cd5e4f2d5b2fd2ad05:create

create or replace force editionable view interface_datamart.vw_adr_drug_device_delete_log (
    pk,
    adr_drug_device_id,
    deleted_rowid,
    deleted_by,
    session_id,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_g_k_device_id as adr_drug_device_id,
        src.deleted_rowid,
        src.deleted_by,
        src.session_id,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_g_k_device_delete_log src;

