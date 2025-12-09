-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986540 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_sae_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_sae_delete_log.sql:null:ee8d60c994c78c63118ed089dac830ff7f28d207:create

create or replace force editionable view interface_datamart.vw_mir_sae_delete_log (
    pk,
    mir_sae_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mir_sae_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mir_sae_delete_log src;

