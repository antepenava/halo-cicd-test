-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329969709 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_wf_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_wf_delete_log.sql:null:c1bef4d366b5e50d2dd9748655ffb8984d81e751:create

create or replace force editionable view interface_datamart.vw_gom_wf_delete_log (
    pk,
    gom_wf_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_wf_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_wf_delete_log src;

