-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993812 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_report_signal_config_det.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_report_signal_config_det.sql:null:2ca54ddd5bfa9abece5695bcf61c46017bf7cbd5:create

create or replace force editionable view interface_datamart.vw_report_signal_config_det (
    parameter,
    value,
    source_rowid
) as
    select
        src.parameter,
        src.value,
        src.rowid as source_rowid
    from
        halodb.vw_report_signal_config_det src;

