-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329963616 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_master_metadata_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_master_metadata_delete_log.sql:null:747c990390d73b039a3192d1f62c67a1a8c0a063:create

create or replace force editionable view interface_datamart.vw_gom_master_metadata_delete_log (
    pk,
    gom_master_metadata_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_master_metadata_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_master_metadata_delete_log src;

