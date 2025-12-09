-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329954581 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_summary_delete_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_summary_delete_log.sql:null:9b00073f6e1f2dfa115086ce474bbf5e4ce46c97:create

create or replace force editionable view interface_datamart.vw_adr_summary_delete_log (
    pk,
    adr_summary_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.gom_e2br3_h_id as adr_summary_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_gom_e2br3_h_delete_log src;

