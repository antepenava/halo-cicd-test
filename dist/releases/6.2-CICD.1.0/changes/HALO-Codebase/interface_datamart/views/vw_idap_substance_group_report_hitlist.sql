-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329972027 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_idap_substance_group_report_hitlist.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_idap_substance_group_report_hitlist.sql:null:b8d7df0fdb54e526d9f0f12b8ae0f6d90c3bd331:create

create or replace force editionable view interface_datamart.vw_idap_substance_group_report_hitlist (
    master_id,
    revision,
    adr,
    nsf,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.adr,
        src.nsf,
        src.rowid as source_rowid
    from
        halodb.vw_idap_substance_group_report_hitlist src;

