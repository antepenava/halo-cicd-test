-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993875 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_report_signal_master_list.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_report_signal_master_list.sql:null:b9594b36297f61a975db8bfa40f392cefb5238a6:create

create or replace force editionable view interface_datamart.vw_report_signal_master_list (
    master_id,
    revision,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.rowid as source_rowid
    from
        halodb.vw_report_signal_master_list src;

