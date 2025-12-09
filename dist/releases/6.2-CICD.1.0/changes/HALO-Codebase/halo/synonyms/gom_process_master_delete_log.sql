-- liquibase formatted sql
-- changeset HALO:1764328974585 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_delete_log.sql:null:3d2a2252fd122181b426c413641e6faa62d7f103:create

create or replace editionable synonym halo.gom_process_master_delete_log for halodb.vw_gom_process_master_delete_log;

