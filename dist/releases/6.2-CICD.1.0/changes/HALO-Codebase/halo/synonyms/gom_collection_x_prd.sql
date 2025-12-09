-- liquibase formatted sql
-- changeset HALO:1764328963162 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_collection_x_prd.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_collection_x_prd.sql:null:2369da731273b457bae6d54fff7471f7bbf67131:create

create or replace editionable synonym halo.gom_collection_x_prd for halodb.vw_gom_collection_x_prd;

