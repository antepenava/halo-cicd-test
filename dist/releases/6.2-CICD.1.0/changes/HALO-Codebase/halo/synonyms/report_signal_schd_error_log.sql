-- liquibase formatted sql
-- changeset HALO:1764329000160 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\report_signal_schd_error_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/report_signal_schd_error_log.sql:null:294eea936ce5994cea968d8a87b1d3517d1e12db:create

create or replace editionable synonym halo.report_signal_schd_error_log for halodb.vw_report_signal_schd_error_log;

