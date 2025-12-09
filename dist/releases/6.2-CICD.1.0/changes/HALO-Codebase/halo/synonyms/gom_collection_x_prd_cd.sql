-- liquibase formatted sql
-- changeset HALO:1764328963232 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_collection_x_prd_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_collection_x_prd_cd.sql:null:016a500b9638235203873efbdb04968cd435b0ae:create

create or replace editionable synonym halo.gom_collection_x_prd_cd for halodb.vw_gom_collection_x_prd_cd;

