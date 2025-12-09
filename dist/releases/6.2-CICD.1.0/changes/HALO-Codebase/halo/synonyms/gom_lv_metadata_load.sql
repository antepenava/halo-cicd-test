-- liquibase formatted sql
-- changeset HALO:1764328972250 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_metadata_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_metadata_load.sql:null:84365914008d3311e2f5a607efbf4bee9b895e81:create

create or replace editionable synonym halo.gom_lv_metadata_load for halodb.vw_gom_lv_metadata_load;

