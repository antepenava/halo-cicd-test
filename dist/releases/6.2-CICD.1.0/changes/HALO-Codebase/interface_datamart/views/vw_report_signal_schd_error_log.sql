-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993957 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_report_signal_schd_error_log.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_report_signal_schd_error_log.sql:null:3edeb81d52788fb8cef1631e373d9d094f117366:create

create or replace force editionable view interface_datamart.vw_report_signal_schd_error_log (
    master_id,
    revision,
    char1,
    char2,
    db_object,
    err_code,
    err_msg,
    err_time,
    ignore_error,
    num1,
    num2,
    sr_num,
    source_rowid
) as
    select
        src.master_id,
        src.revision,
        src.char1,
        src.char2,
        src.db_object,
        src.err_code,
        src.err_msg,
        src.err_time,
        src.ignore_error,
        src.num1,
        src.num2,
        src.sr_num,
        src.rowid as source_rowid
    from
        halodb.vw_report_signal_schd_error_log src;

