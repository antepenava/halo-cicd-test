-- liquibase formatted sql
-- changeset HALO:1764328972667 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_master_metadata_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_master_metadata_delete_log.sql:null:00414671ceecbd69cb6e17e7431f6923fdd0de49:create

create or replace editionable synonym halo.gom_master_metadata_delete_log for halodb.vw_gom_master_metadata_delete_log;

