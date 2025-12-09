-- liquibase formatted sql
-- changeset HALO:1764328989560 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_info_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_info_delete_log.sql:null:a34dfb1d7d8a88b4523541a4b6c667e896d0d11d:create

create or replace editionable synonym halo.mir_device_info_delete_log for halodb.vw_mir_device_info_delete_log;

