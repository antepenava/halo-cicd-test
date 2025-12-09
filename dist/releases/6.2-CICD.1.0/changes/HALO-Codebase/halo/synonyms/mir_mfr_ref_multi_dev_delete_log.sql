-- liquibase formatted sql
-- changeset HALO:1764328991246 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_mfr_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_mfr_ref_multi_dev_delete_log.sql:null:7592b7ef2b236fb7c2e7e7519a63ab698dfdd20e:create

create or replace editionable synonym halo.mir_mfr_ref_multi_dev_delete_log for halodb.vw_mir_mfr_ref_multi_dev_delete_log;

