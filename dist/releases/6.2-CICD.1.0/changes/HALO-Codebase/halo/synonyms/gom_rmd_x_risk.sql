-- liquibase formatted sql
-- changeset HALO:1764328975987 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rmd_x_risk.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rmd_x_risk.sql:null:764c5d9a0ad7ff89e9a4d479a8f405696f4a3ee1:create

create or replace editionable synonym halo.gom_rmd_x_risk for halodb.vw_gom_rmd_x_risk;

