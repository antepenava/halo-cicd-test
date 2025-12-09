-- liquibase formatted sql
-- changeset HALO:1764328991544 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_nca_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_nca_ref_multi_dev_delete_log.sql:null:243b2725d380914c5e53d928ed45e984fd7042c8:create

create or replace editionable synonym halo.mir_nca_ref_multi_dev_delete_log for halodb.vw_mir_nca_ref_multi_dev_delete_log;

