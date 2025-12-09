-- liquibase formatted sql
-- changeset HALO:1764328990006 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_eudamed_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_eudamed_ref_fsca_delete_log.sql:null:614667befd9fc892fb86f7c2eb10addc2036ff63:create

create or replace editionable synonym halo.mir_eudamed_ref_fsca_delete_log for halodb.vw_mir_eudamed_ref_fsca_delete_log;

