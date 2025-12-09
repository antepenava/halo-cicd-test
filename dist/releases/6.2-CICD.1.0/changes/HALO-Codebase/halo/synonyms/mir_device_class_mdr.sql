-- liquibase formatted sql
-- changeset HALO:1764328989360 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_class_mdr.sql:null:e910a40a2f0d510fcb4887d41f907a72e730a82a:create

create or replace editionable synonym halo.mir_device_class_mdr for halodb.vw_mir_device_class_mdr;

