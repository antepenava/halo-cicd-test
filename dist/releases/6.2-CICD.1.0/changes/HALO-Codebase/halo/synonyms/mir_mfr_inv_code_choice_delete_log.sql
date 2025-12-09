-- liquibase formatted sql
-- changeset HALO:1764328990787 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_inv_code_choice_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_inv_code_choice_delete_log.sql:null:19ea3a4d16345059a359db11e2c88c0d4a9bdeab:create

create or replace editionable synonym halo.mir_mfr_inv_code_choice_delete_log for halodb.vw_mir_mfr_inv_code_choice_delete_log;

