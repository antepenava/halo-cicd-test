-- liquibase formatted sql
-- changeset HALO:1764328976257 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rmd_x_territory.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rmd_x_territory.sql:null:725628e1bd831fee20292a11b74e751b247f09c8:create

create or replace editionable synonym halo.gom_rmd_x_territory for halodb.vw_gom_rmd_x_territory;

