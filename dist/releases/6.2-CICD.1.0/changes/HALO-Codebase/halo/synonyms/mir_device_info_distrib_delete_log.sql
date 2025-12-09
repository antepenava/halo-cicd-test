-- liquibase formatted sql
-- changeset HALO:1764328989708 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mir_device_info_distrib_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mir_device_info_distrib_delete_log.sql:null:5878323a18faeb8b5a4eb719b7b5eae3d17770de:create

create or replace editionable synonym halo.mir_device_info_distrib_delete_log for halodb.vw_mir_device_info_distrib_delete_log;

