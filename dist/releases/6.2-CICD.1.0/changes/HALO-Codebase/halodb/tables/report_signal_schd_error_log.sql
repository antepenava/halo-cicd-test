-- liquibase formatted sql
-- changeset HALODB:1764329715686 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\report_signal_schd_error_log.sql
-- sqlcl_snapshot src/database/halodb/tables/report_signal_schd_error_log.sql:null:0ba9141ffddcd9fe1bf42bd9b4f68fdc90d5bf76:create

create table halodb.report_signal_schd_error_log (
    sr_num       number(38, 10),
    master_id    number(38, 10),
    revision     number(38, 10),
    err_code     number(38, 10),
    err_msg      varchar2(4000 char),
    db_object    varchar2(4000 char),
    num1         number(38, 10),
    num2         number(38, 10),
    char1        varchar2(4000 char),
    char2        varchar2(4000 char),
    entity_id    number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    err_time     timestamp(6) default systimestamp,
    ignore_error number(1, 0)
);

