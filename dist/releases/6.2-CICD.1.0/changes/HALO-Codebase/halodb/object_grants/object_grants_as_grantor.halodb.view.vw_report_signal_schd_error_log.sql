-- liquibase formatted sql
-- changeset HALODB:1764246599769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_report_signal_schd_error_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_report_signal_schd_error_log.sql:null:1cc58a80dc9556240080fc1ffbcb6b651fa1d0cc:create

grant delete on halodb.vw_report_signal_schd_error_log to halo;

grant insert on halodb.vw_report_signal_schd_error_log to halo;

grant select on halodb.vw_report_signal_schd_error_log to halo with grant option;

grant select on halodb.vw_report_signal_schd_error_log to interface_datamart with grant option;

grant update on halodb.vw_report_signal_schd_error_log to halo;

