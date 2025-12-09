-- liquibase formatted sql
-- changeset HALO:1764328991401 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_nca_ref_fsca_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_nca_ref_fsca_delete_log.sql:null:7eaf67f72582f3d74297c374c30523bce97cff61:create

create or replace editionable synonym halo.mir_nca_ref_fsca_delete_log for halodb.vw_mir_nca_ref_fsca_delete_log;

