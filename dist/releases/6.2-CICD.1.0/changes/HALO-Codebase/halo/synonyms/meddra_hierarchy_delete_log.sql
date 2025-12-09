-- liquibase formatted sql
-- changeset HALO:1764328984374 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hierarchy_delete_log.sql:null:e69562487f7363c8d502f6dc5daf6b116013684f:create

create or replace editionable synonym halo.meddra_hierarchy_delete_log for halodb.vw_meddra_hierarchy_delete_log;

