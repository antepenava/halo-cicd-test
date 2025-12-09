-- liquibase formatted sql
-- changeset HALODB:1764329939213 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_report_signal_schd_error_log.sql
-- sqlcl_snapshot src/database/halodb/views/vw_report_signal_schd_error_log.sql:null:eb8b824843457f0d91798963f1254d5217fb2813:create

create or replace force editionable view halodb.vw_report_signal_schd_error_log (
    sr_num,
    master_id,
    revision,
    err_code,
    err_msg,
    db_object,
    num1,
    num2,
    char1,
    char2,
    err_time,
    ignore_error,
    entity_id
) as
    select
        src.sr_num,
        src.master_id,
        src.revision,
        src.err_code,
        src.err_msg,
        src.db_object,
        src.num1,
        src.num2,
        src.char1,
        src.char2,
        src.err_time,
        src.ignore_error,
        src.entity_id
    from
        halodb.report_signal_schd_error_log src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

