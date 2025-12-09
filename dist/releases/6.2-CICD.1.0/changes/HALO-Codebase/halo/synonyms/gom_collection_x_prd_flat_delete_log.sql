-- liquibase formatted sql
-- changeset HALO:1764328963436 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_collection_x_prd_flat_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_collection_x_prd_flat_delete_log.sql:null:dbccb2b8046de97d28ba69a6a32ecc0c6aabf1e6:create

create or replace editionable synonym halo.gom_collection_x_prd_flat_delete_log for halodb.vw_gom_collection_x_prd_flat_delete_log;

