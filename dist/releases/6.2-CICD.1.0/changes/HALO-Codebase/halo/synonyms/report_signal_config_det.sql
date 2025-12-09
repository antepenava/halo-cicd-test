-- liquibase formatted sql
-- changeset HALO:1764329000031 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\report_signal_config_det.sql
-- sqlcl_snapshot src/database/halo/synonyms/report_signal_config_det.sql:null:54aaf28010b2fbf79113f120c2e5e5d9ccd16389:create

create or replace editionable synonym halo.report_signal_config_det for halodb.vw_report_signal_config_det;

