-- liquibase formatted sql
-- changeset HALO:1764328972111 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_metadata.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_metadata.sql:null:0f40bce8a810eb01322f39962c8e7e459154d4ce:create

create or replace editionable synonym halo.gom_lv_metadata for halodb.vw_gom_lv_metadata;

