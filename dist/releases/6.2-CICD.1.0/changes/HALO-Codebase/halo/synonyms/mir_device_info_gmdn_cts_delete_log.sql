-- liquibase formatted sql
-- changeset HALO:1764328989842 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_info_gmdn_cts_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_info_gmdn_cts_delete_log.sql:null:630087c6696cccd02992a10c025f5cc6ef989d83:create

create or replace editionable synonym halo.mir_device_info_gmdn_cts_delete_log for halodb.vw_mir_device_info_gmdn_cts_delete_log;

