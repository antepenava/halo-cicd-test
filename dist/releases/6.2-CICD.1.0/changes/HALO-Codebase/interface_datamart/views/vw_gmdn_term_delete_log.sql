-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956060 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gmdn_term_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gmdn_term_delete_log.sql:null:8d15383c77b21335706e439c12fe06dfe0a52e19:create

create or replace force editionable view interface_datamart.vw_gmdn_term_delete_log (
    pk,
    gmdn_term_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gmdn_term_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gmdn_term_delete_log src;

