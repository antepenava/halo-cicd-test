-- liquibase formatted sql
-- changeset HALO:1764328990137 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_eudamed_ref_multi_dev_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_eudamed_ref_multi_dev_delete_log.sql:null:f7c50240d947ef18de4746ab59649ac3c9ed5426:create

create or replace editionable synonym halo.mir_eudamed_ref_multi_dev_delete_log for halodb.vw_mir_eudamed_ref_multi_dev_delete_log;

