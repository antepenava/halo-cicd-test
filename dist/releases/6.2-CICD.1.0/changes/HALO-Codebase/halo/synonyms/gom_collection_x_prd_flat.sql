-- liquibase formatted sql
-- changeset HALO:1764328963365 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_collection_x_prd_flat.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_collection_x_prd_flat.sql:null:517f5da9982fd7d3cdbf378df41e1c4f2f7294bc:create

create or replace editionable synonym halo.gom_collection_x_prd_flat for halodb.vw_gom_collection_x_prd_flat;

