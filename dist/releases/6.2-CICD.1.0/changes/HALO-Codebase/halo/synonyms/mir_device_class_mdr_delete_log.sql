-- liquibase formatted sql
-- changeset HALO:1764328989426 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_class_mdr_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_class_mdr_delete_log.sql:null:4470a8256c2be9bb548d1dc18700056e4c7b54d7:create

create or replace editionable synonym halo.mir_device_class_mdr_delete_log for halodb.vw_mir_device_class_mdr_delete_log;

