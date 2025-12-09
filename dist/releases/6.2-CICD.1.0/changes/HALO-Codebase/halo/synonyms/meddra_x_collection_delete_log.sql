-- liquibase formatted sql
-- changeset HALO:1764328987934 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_x_collection_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_x_collection_delete_log.sql:null:30416ad69e4d2e64a73b23c634304bd72b85a0d3:create

create or replace editionable synonym halo.meddra_x_collection_delete_log for halodb.vw_meddra_x_collection_delete_log;

