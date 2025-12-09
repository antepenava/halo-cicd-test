-- liquibase formatted sql
-- changeset HALO:1764328961931 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_adr_import_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_adr_import_log.sql:null:7f1a144fd130af6248e6a44b4394dedb9428a00b:create

create or replace editionable synonym halo.gom_adr_import_log for halodb.vw_gom_adr_import_log;

