-- liquibase formatted sql
-- changeset HALO:1764328990919 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_investigation_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_investigation_delete_log.sql:null:44ad5a623777035c2a4175fb1a50efd2de127710:create

create or replace editionable synonym halo.mir_mfr_investigation_delete_log for halodb.vw_mir_mfr_investigation_delete_log;

