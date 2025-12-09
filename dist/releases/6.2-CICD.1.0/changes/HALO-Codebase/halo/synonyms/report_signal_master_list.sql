-- liquibase formatted sql
-- changeset HALO:1764329000097 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\report_signal_master_list.sql
-- sqlcl_snapshot src/database/halo/synonyms/report_signal_master_list.sql:null:1695f99d835e7f26be987f2a0d43ab2f6d4e7485:create

create or replace editionable synonym halo.report_signal_master_list for halodb.vw_report_signal_master_list;

