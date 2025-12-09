-- liquibase formatted sql
-- changeset HALO:1764328991080 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_ref_fsca_delete_log.sql:null:9a208bc48560b7b1a0f03cf68f53dfcfd2fb723f:create

create or replace editionable synonym halo.mir_mfr_ref_fsca_delete_log for halodb.vw_mir_mfr_ref_fsca_delete_log;

