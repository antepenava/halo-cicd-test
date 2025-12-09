-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329956876 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_agreements_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_agreements_delete_log.sql:null:3e344b23d6d3a8923317420bf887dad4fec71082:create

create or replace force editionable view interface_datamart.vw_gom_agreements_delete_log (
    pk,
    gom_agreements_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_agreements_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_agreements_delete_log src;

