-- liquibase formatted sql
-- changeset HALO:1764328963298 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_collection_x_prd_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_collection_x_prd_delete_log.sql:null:5c269c73441971c3b26a7572d5eb7b875bb3223d:create

create or replace editionable synonym halo.gom_collection_x_prd_delete_log for halodb.vw_gom_collection_x_prd_delete_log;

