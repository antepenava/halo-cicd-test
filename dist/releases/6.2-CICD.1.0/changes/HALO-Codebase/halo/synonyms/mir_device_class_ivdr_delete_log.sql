-- liquibase formatted sql
-- changeset HALO:1764328989293 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_class_ivdr_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_class_ivdr_delete_log.sql:null:86b1d46b97edc1a4f3241f6ac0cef0f00a2c5d4f:create

create or replace editionable synonym halo.mir_device_class_ivdr_delete_log for halodb.vw_mir_device_class_ivdr_delete_log;

